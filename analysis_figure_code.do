
cd "/Users/andyyuan/Library/CloudStorage/Dropbox/Derek patent project"

* demographic variables for regressions or summary stats
global demographics_reg = "age_* male race_* household_income_* education_* poli_view_* fami_patent_*"
global demographics_sum = "age_* female male non_binary race_* household_income_* education_*"


use "data/data_clean.dta", clear

***** summary statistics
keep if experiment_set == 1

eststo clear
eststo model1: estpost summarize $demographics_sum
eststo model2: estpost summarize $demographics_sum if ad_1 == 1
eststo model3: estpost summarize $demographics_sum if ad_2 == 1
eststo model4: estpost summarize $demographics_sum if ad_3 == 1
eststo model5: estpost summarize $demographics_sum if ad_4 == 1
eststo model6: estpost summarize $demographics_sum if ad_5 == 1
eststo model7: estpost summarize $demographics_sum if ad_6 == 1
esttab using "results/summary_stats.csv", replace ///
cells("mean(fmt(3))") ///
label



** regressions 
use "data/data_clean.dta", clear

eststo clear
eststo model1: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg, noabsorb vce(robust)
eststo model2: reghdfe wtp ad_1 ad_2 ad_3 ad_4 ad_6 $demographics_reg i.endowment i.ad_category, noabsorb vce(robust)



********************************************************
*****estimate the baseline results *********************
********************************************************

use "data/data_clean.dta", clear



local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (50) 400) ///
text(100 1 "$`coef_1'") text(100 2.5 "$`coef_2'") text(100 4 "$`coef_3'") text(100 5.5 "$`coef_4'")  ///
text(100 7 "$`coef_5'")  text(100 8.5 "$`coef_6'") ///
text(375 2.5 "{it:p}-value=`p_value_2'") text(375 4 "{it:p}-value=`p_value_3'") /// 
text(375 5.5 "{it:p}-value=`p_value_4'") text(375 7 "{it:p}-value=`p_value_5'") ///
text(375 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/baseline_ad.pdf", replace

***************************************************************************************
***** high cost category ***************************************************************
***************************************************************************************


use "data/data_clean.dta", clear

keep if experiment_set == 2

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if ad_category == 1, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if ad_category == 1, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (100) 700) ///
text(200 1 "$`coef_1'") text(200 2.5 "$`coef_2'") text(200 4 "$`coef_3'") text(200 5.5 "$`coef_4'")  ///
text(200 7 "$`coef_5'")  text(200 8.5 "$`coef_6'") ///
text(675 2.5 "{it:p}-value=`p_value_2'") text(675 4 "{it:p}-value=`p_value_3'") /// 
text(675 5.5 "{it:p}-value=`p_value_4'") text(675 7 "{it:p}-value=`p_value_5'") ///
text(675 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/cost_high_product_ad.pdf", replace


***************************************************************************************
***** low cost category ***************************************************************
***************************************************************************************


use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if ad_category == 2, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if ad_category == 2, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (25) 200) ///
text(15 1 "$`coef_1'") text(15 2.5 "$`coef_2'") text(15 4 "$`coef_3'") text(15 5.5 "$`coef_4'")  ///
text(15 7 "$`coef_5'")  text(15 8.5 "$`coef_6'") ///
text(175 2.5 "{it:p}-value=`p_value_2'") text(175 4 "{it:p}-value=`p_value_3'") /// 
text(175 5.5 "{it:p}-value=`p_value_4'") text(175 7 "{it:p}-value=`p_value_5'") ///
text(175 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/cost_low_product_ad.pdf", replace

*******************************************************************************
********** medium cost category ***********************************************
*******************************************************************************

use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if ad_category == 3, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if ad_category == 3, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (50) 250) ///
text(50 1 "$`coef_1'") text(50 2.5 "$`coef_2'") text(50 4 "$`coef_3'") text(50 5.5 "$`coef_4'")  ///
text(50 7 "$`coef_5'")  text(50 8.5 "$`coef_6'") ///
text(225 2.5 "{it:p}-value=`p_value_2'") text(225 4 "{it:p}-value=`p_value_3'") /// 
text(225 5.5 "{it:p}-value=`p_value_4'") text(225 7 "{it:p}-value=`p_value_5'") ///
text(225 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/cost_medium_product_ad.pdf", replace

**********************************************************************************
******* endowment 500 ************************************************************
**********************************************************************************

use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if endowment == 500, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if endowment == 500, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (50) 250) ///
text(50 1 "$`coef_1'") text(50 2.5 "$`coef_2'") text(50 4 "$`coef_3'") text(50 5.5 "$`coef_4'")  ///
text(50 7 "$`coef_5'")  text(50 8.5 "$`coef_6'") ///
text(225 2.5 "{it:p}-value=`p_value_2'") text(225 4 "{it:p}-value=`p_value_3'") /// 
text(225 5.5 "{it:p}-value=`p_value_4'") text(225 7 "{it:p}-value=`p_value_5'") ///
text(225 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/endowment_500_result.pdf", replace

********************************************************************************
******* endowment 1000 *********************************************************
********************************************************************************

use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if endowment == 1000, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if endowment == 1000, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (50) 400) ///
text(75 1 "$`coef_1'") text(75 2.5 "$`coef_2'") text(75 4 "$`coef_3'") text(75 5.5 "$`coef_4'")  ///
text(75 7 "$`coef_5'")  text(75 8.5 "$`coef_6'") ///
text(375 2.5 "{it:p}-value=`p_value_2'") text(375 4 "{it:p}-value=`p_value_3'") /// 
text(375 5.5 "{it:p}-value=`p_value_4'") text(375 7 "{it:p}-value=`p_value_5'") ///
text(375 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/endowment_1000_result.pdf", replace

********************************************************************************
****** endowment 2000 **********************************************************
********************************************************************************

use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if endowment == 2000, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if endowment == 2000, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (100) 600) ///
text(100 1 "$`coef_1'") text(100 2.5 "$`coef_2'") text(100 4 "$`coef_3'") text(100 5.5 "$`coef_4'")  ///
text(100 7 "$`coef_5'")  text(100 8.5 "$`coef_6'") ///
text(550 2.5 "{it:p}-value=`p_value_2'") text(550 4 "{it:p}-value=`p_value_3'") /// 
text(550 5.5 "{it:p}-value=`p_value_4'") text(550 7 "{it:p}-value=`p_value_5'") ///
text(550 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/endowment_2000_result.pdf", replace

********************************************************************************
****** not familiar with patents ***********************************************
********************************************************************************

use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if fami_patent_n_f == 1 | fami_patent_s_f == 1, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if fami_patent_n_f == 1 | fami_patent_s_f == 1, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (50) 300) ///
text(50 1 "$`coef_1'") text(50 2.5 "$`coef_2'") text(50 4 "$`coef_3'") text(50 5.5 "$`coef_4'")  ///
text(50 7 "$`coef_5'")  text(50 8.5 "$`coef_6'") ///
text(250 2.5 "{it:p}-value=`p_value_2'") text(250 4 "{it:p}-value=`p_value_3'") /// 
text(250 5.5 "{it:p}-value=`p_value_4'") text(250 7 "{it:p}-value=`p_value_5'") ///
text(250 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/familiar_with_patent_low_result.pdf", replace

********************************************************************************
********** familiar with patents ***********************************************
********************************************************************************

use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if fami_patent_e_f == 1 | fami_patent_v_f == 1, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if fami_patent_e_f == 1 | fami_patent_v_f == 1, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (100) 500) ///
text(75 1 "$`coef_1'") text(75 2.5 "$`coef_2'") text(75 4 "$`coef_3'") text(75 5.5 "$`coef_4'")  ///
text(75 7 "$`coef_5'")  text(75 8.5 "$`coef_6'") ///
text(450 2.5 "{it:p}-value=`p_value_2'") text(450 4 "{it:p}-value=`p_value_3'") /// 
text(450 5.5 "{it:p}-value=`p_value_4'") text(450 7 "{it:p}-value=`p_value_5'") ///
text(450 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/familiar_with_patent_high_result.pdf", replace

********************************************************************************
****** political view: liberal *************************************************
********************************************************************************

use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if poli_view_l == 1 | poli_view_v_l == 1, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if poli_view_l == 1 | poli_view_v_l == 1, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (100) 500) ///
text(75 1 "$`coef_1'") text(75 2.5 "$`coef_2'") text(75 4 "$`coef_3'") text(75 5.5 "$`coef_4'")  ///
text(75 7 "$`coef_5'")  text(75 8.5 "$`coef_6'") ///
text(450 2.5 "{it:p}-value=`p_value_2'") text(450 4 "{it:p}-value=`p_value_3'") /// 
text(450 5.5 "{it:p}-value=`p_value_4'") text(450 7 "{it:p}-value=`p_value_5'") ///
text(450 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/political_view_liberal.pdf", replace

********************************************************************************
****** political view: conservative ********************************************
********************************************************************************

use "data/data_clean.dta", clear

local row = 1
mat R = J(6,4,.)

reg wtp ad_1 ad_2 ad_3 ad_4 ad_5 ad_6 if poli_view_c == 1 | poli_view_v_c == 1, nocons vce(robust)

mat li r(table)
di

foreach X in ad_5 ad_1 ad_2 ad_3 ad_4 ad_6 {
	
	mat R[`row', 1] = _b[`X']
	mat R[`row', 2] = _b[`X'] - 1.96*_se[`X']
	mat R[`row', 3] = _b[`X'] + 1.96*_se[`X']
	mat R[`row', 4] = `row'
	local coef_`row' = string(_b[`X'], "%8.0f")
	format
	local ++row
	
}

*** create p-values testing the differences from the baseline ad_5

local row = 2
reg wtp ad_1 ad_2 ad_3 ad_4 ad_6 if poli_view_c == 1 | poli_view_v_c == 1, vce(robust)

foreach X in ad_1 ad_2 ad_3 ad_4 ad_6{
	
	local t = _b[`X']/_se[`X']
	local p = 2*ttail(e(df_r),abs(`t'))
    local p_value_`row' = substr(string(`p', "%8.2f"), 2, .)
	local ++row
	
}


clear
svmat R
lab var R1 "Willingness to Pay"

label define R4 1 "Baseline" 2 "Ad: Patented" 3 "Ad: Patent Pending" 4 "Ad: Consumer Report" ///
5 "Ad: Consumer Recommendation" 6 "Ad: More Information"
label values R4 R4
sort R4

gen x_value = R4 if R4 == 1
replace x_value = R4 + 0.5 if R4 == 2
replace x_value = R4 + 1 if R4 == 3
replace x_value = R4 + 1.5 if R4 == 4
replace x_value = R4 + 2 if R4 == 5
replace x_value = R4 + 2.5 if R4 == 6
sort x_value
list x_value R4, sepby(R4)

* generate graph
twoway(bar R1 x_value, fi(inten10) lc(black) lw(medium)) ///
(rcap R3 R2 x_value, lc(gs5)), ///
legend(off) ///
xlabel(1.0 "Baseline" 2.5 `""Ad:" "Patented""' 4 `""Ad:" "Patent" "Pending""' 5.5 `""Ad:" "Consumer" "Report""' 7 `""Ad:" "Consumer" "Recommendation""' 8.5 `""Ad:" "More" "Information""') ///
xtitle("") ///
ylabel(0 (50) 300) ///
text(75 1 "$`coef_1'") text(75 2.5 "$`coef_2'") text(75 4 "$`coef_3'") text(75 5.5 "$`coef_4'")  ///
text(75 7 "$`coef_5'")  text(75 8.5 "$`coef_6'") ///
text(275 2.5 "{it:p}-value=`p_value_2'") text(275 4 "{it:p}-value=`p_value_3'") /// 
text(275 5.5 "{it:p}-value=`p_value_4'") text(275 7 "{it:p}-value=`p_value_5'") ///
text(275 8.5 "{it:p}-value=`p_value_6'") ///
ytitle("Willingness to Pay ($)") ///
graphregion(color(white)) bgcolor(white) ///
scheme(s1color)

graph display, ysize(5) xsize(9)
graph export "results/political_view_conservative.pdf", replace







