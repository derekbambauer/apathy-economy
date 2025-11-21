
cd "/Users/andyyuan/Library/CloudStorage/Dropbox/Derek patent project/results"

***************************************************************
******* first set of experiments ******************************
***************************************************************

import delimited "/Users/andyyuan/Library/CloudStorage/Dropbox/Derek patent project/data/dataset_final.csv", clear

* drop the observations where respondents did not finish the survey
drop if finished == "FALSE"

* gen experiment set 

gen experiment_set = 1

* drop the second set of experiments
drop wtp_2 fami_product_2 product_type_2 ad_assigned_2

rename wtp_1 wtp
rename fami_product_1 fami_product
rename product_type_1 product_type
rename ad_assigned_1 ad_assigned

encode age, gen(age_1)
drop age
rename age_1 age

* generate dummies for each age category
tabulate age, generate(age)

rename age1 age_18_24
label var age_18_24 "Age: 18-24"

rename age2 age_25_34
label var age_25_34 "Age: 25-34"

rename age3 age_35_44
label var age_35_44 "Age: 35-44"

rename age4 age_45_54
label var age_45_54 "Age: 45-54"

rename age5 age_55_65
label var age_55_65 "Age: 55-65"

rename age6 age_66_older
label var age_66_older "Age: 66+"

****** gender
encode gender, gen(gender_1)
drop gender
rename gender_1 gender
drop gender_other

tabulate gender, generate(gender)
rename gender1 female
label var female "Female"
rename gender2 male
label var male "Male"
rename gender3 non_binary
label var non_binary "Non-Binary"

****** race
encode race_ethnicity, gen(race_ethnicity_1)
drop race_ethnicity
rename race_ethnicity_1 race_ethnicity
drop race_ethnicity_other

gen race_white = 0
replace race_white = 1 if race_ethnicity == 17
label var race_white "White"

gen race_black = 0
replace race_black = 1 if race_ethnicity == 4
label var race_black "Black"

gen race_asian = 0
replace race_asian =1 if race_ethnicity == 2 | race_ethnicity == 3
label var race_asian "Asian"

gen race_hispanic = 0
replace race_hispanic = 1 if race_ethnicity == 7 | race_ethnicity == 22
label var race_hispanic "Hispanic"

gen race_mixed = 0
replace race_mixed =1 if race_white == 0 & race_black == 0 & race_asian == 0 & race_hispanic == 0
label var race_mixed "Mixed or Other Race"

drop race_ethnicity

****** household income

encode household_income, gen(household_income_1)
drop household_income
rename household_income_1 household_income

gen household_income_0_9999 = 0
replace household_income_0_9999 = 1 if household_income == 1
label var household_income_0_9999 "Household Income: 0 - 9999"

gen household_income_10000_24999 = 0
replace household_income_10000_24999 = 1 if household_income == 2
label var household_income_10000_24999 "Household Income: 10000 - 24999"

gen household_income_25000_49999 = 0
replace household_income_25000_49999 = 1 if household_income == 5
label var household_income_25000_49999 "Household Income: 25000 - 49999"

gen household_income_50000_74999 = 0
replace household_income_50000_74999 = 1 if household_income == 6
label var household_income_50000_74999 "Household Income: 50000 - 74999"

gen household_income_75000_99999 = 0
replace household_income_75000_99999 = 1 if household_income == 7
label var household_income_75000_99999 "Household Income: 75000 - 99999"


gen household_income_100000_149999 = 0
replace household_income_100000_149999 = 1 if household_income == 3
label var household_income_100000_149999 "Household Income: 100000 - 149999"

gen household_income_150000_more = 0
replace household_income_150000_more = 1 if household_income == 4
label var household_income_150000_more "Household Income: 150000 or more"

gen household_income_not_answer = 0
replace household_income_not_answer = 1 if household_income == 8
label var household_income_not_answer "Household Income: prefer not to answer"

******** education

encode education, gen(education_1)
drop education
rename education_1 education

gen education_some_high_school = 0
replace education_some_high_school = 1 if education == 8
label var education_some_high_school "Education: Some High School"

gen education_high_school_graduate = 0
replace education_high_school_graduate = 1 if education == 4
label var education_high_school_graduate "Education: High School Graduate"

gen education_technical_training = 0
replace education_technical_training = 1 if education == 9
label var education_technical_training "Education: Technical/Trade/Vocational School"

gen education_some_college = 0
replace education_some_college = 1 if education == 7
label var education_some_college "Education: Some College"

gen education_associate = 0
replace education_associate = 1 if education == 1
label var education_associate "Education: Associate Degree"

gen education_bachelor = 0
replace education_bachelor = 1 if education == 2
label var education_bachelor "Education: Bachelor Degree"

gen education_graduate = 0
replace education_graduate = 1 if education == 3 | education == 5 | education == 6
label var education_graduate "Education: Graduate Degree or Higher"

********** political view

encode political_view, gen(political_view_1)
drop political_view
rename political_view_1 political_view

gen poli_view_v_c = 0
replace poli_view_v_c = 1 if political_view == 5
label var poli_view_v_c "Very Conservative"

gen poli_view_c = 0
replace poli_view_c = 1 if political_view == 1
label var poli_view_c "Conservative"

gen poli_view_m = 0
replace poli_view_m = 1 if political_view == 3
label var poli_view_m "Moderate"

gen poli_view_l = 0
replace poli_view_l = 1 if political_view == 2
label var poli_view_l "Liberal"

gen poli_view_v_l = 0
replace poli_view_v_l = 1 if political_view == 6
label var poli_view_v_l "Very Liberal"

gen poli_view_n_a = 0
replace poli_view_n_a = 1 if political_view == 4
label var poli_view_n_a "Prefer not to answer"

********** familiarity with patents

encode fami_patent, gen(fami_patent1)
drop fami_patent
rename fami_patent1 fami_patent

tabulate fami_patent, gen(fami_patent)

rename fami_patent1 fami_patent_e_f
label var fami_patent_e_f "Extremely Familiar with Patent"

rename fami_patent2 fami_patent_m_f
label var fami_patent_m_f "Moderately Familiar with Patent"

rename fami_patent3 fami_patent_n_f
label var fami_patent_n_f "Not Familiar with Patent"

rename fami_patent4 fami_patent_s_f
label var fami_patent_s_f "Slightly Familiar with Patent"

rename fami_patent5 fami_patent_v_f
label var fami_patent_v_f "Very Familiar with Patent"

*********** familiarity level with assigned product

encode fami_product, gen(fami_product_1)
drop fami_product
rename fami_product_1 fami_product


************* ad category
encode ad_category, gen(ad_category_1)
drop ad_category
rename ad_category_1 ad_category
label var ad_category "Assigned Ad (Category of Costs)"

************ product type
encode product_type, gen(product_type_1)
drop product_type
rename product_type_1 product_type

label var product_type "Assigned Product"

********** assigned ad type
encode ad_assigned, gen(ad_assigned_1)
drop ad_assigned
rename ad_assigned_1 ad_assigned
label var ad_assigned "Assigned Ad Type"

gen ad_1 = 0
replace ad_1 = 1 if ad_assigned == 1 | ad_assigned == 2 | ad_assigned == 3 

gen ad_2 = 0
replace ad_2 = 1 if ad_assigned == 4 | ad_assigned == 5 | ad_assigned == 6

gen ad_3 = 0
replace ad_3 = 1 if ad_assigned == 7 | ad_assigned == 8 | ad_assigned == 9

gen ad_4 = 0
replace ad_4 = 1 if ad_assigned == 10 | ad_assigned == 11 | ad_assigned == 12

gen ad_5 = 0
replace ad_5 = 1 if ad_assigned == 13 | ad_assigned == 14 | ad_assigned == 15

gen ad_6 = 0
replace ad_6 = 1 if ad_assigned == 16 | ad_assigned == 17 | ad_assigned == 18

save "/Users/andyyuan/Library/CloudStorage/Dropbox/Derek patent project/data/data_clean_1.dta", replace

***************************************************************
******** second set of experiments ****************************
***************************************************************

import delimited "/Users/andyyuan/Library/CloudStorage/Dropbox/Derek patent project/data/dataset_final.csv", clear

* drop the observations where respondents did not finish the survey
drop if finished == "FALSE"

gen experiment_set = 2

* drop the second set of experiments
drop wtp_1 fami_product_1 product_type_1 ad_assigned_1

rename wtp_2 wtp
rename fami_product_2 fami_product
rename product_type_2 product_type
rename ad_assigned_2 ad_assigned

encode age, gen(age_1)
drop age
rename age_1 age

* generate dummies for each age category
tabulate age, generate(age)

rename age1 age_18_24
label var age_18_24 "Age: 18-24"

rename age2 age_25_34
label var age_25_34 "Age: 25-34"

rename age3 age_35_44
label var age_35_44 "Age: 35-44"

rename age4 age_45_54
label var age_45_54 "Age: 45-54"

rename age5 age_55_65
label var age_55_65 "Age: 55-65"

rename age6 age_66_older
label var age_66_older "Age: 66+"

****** gender
encode gender, gen(gender_1)
drop gender
rename gender_1 gender
drop gender_other

tabulate gender, generate(gender)
rename gender1 female
label var female "Female"
rename gender2 male
label var male "Male"
rename gender3 non_binary
label var non_binary "Non-Binary"

****** race
encode race_ethnicity, gen(race_ethnicity_1)
drop race_ethnicity
rename race_ethnicity_1 race_ethnicity
drop race_ethnicity_other

gen race_white = 0
replace race_white = 1 if race_ethnicity == 17
label var race_white "White"

gen race_black = 0
replace race_black = 1 if race_ethnicity == 4
label var race_black "Black"

gen race_asian = 0
replace race_asian =1 if race_ethnicity == 2 | race_ethnicity == 3
label var race_asian "Asian"

gen race_hispanic = 0
replace race_hispanic = 1 if race_ethnicity == 7 | race_ethnicity == 22
label var race_hispanic "Hispanic"

gen race_mixed = 0
replace race_mixed =1 if race_white == 0 & race_black == 0 & race_asian == 0 & race_hispanic == 0
label var race_mixed "Mixed or Other Race"

drop race_ethnicity

****** household income

encode household_income, gen(household_income_1)
drop household_income
rename household_income_1 household_income

gen household_income_0_9999 = 0
replace household_income_0_9999 = 1 if household_income == 1
label var household_income_0_9999 "Household Income: 0 - 9999"

gen household_income_10000_24999 = 0
replace household_income_10000_24999 = 1 if household_income == 2
label var household_income_10000_24999 "Household Income: 10000 - 24999"

gen household_income_25000_49999 = 0
replace household_income_25000_49999 = 1 if household_income == 5
label var household_income_25000_49999 "Household Income: 25000 - 49999"

gen household_income_50000_74999 = 0
replace household_income_50000_74999 = 1 if household_income == 6
label var household_income_50000_74999 "Household Income: 50000 - 74999"

gen household_income_75000_99999 = 0
replace household_income_75000_99999 = 1 if household_income == 7
label var household_income_75000_99999 "Household Income: 75000 - 99999"


gen household_income_100000_149999 = 0
replace household_income_100000_149999 = 1 if household_income == 3
label var household_income_100000_149999 "Household Income: 100000 - 149999"

gen household_income_150000_more = 0
replace household_income_150000_more = 1 if household_income == 4
label var household_income_150000_more "Household Income: 150000 or more"

gen household_income_not_answer = 0
replace household_income_not_answer = 1 if household_income == 8
label var household_income_not_answer "Household Income: prefer not to answer"

******** education

encode education, gen(education_1)
drop education
rename education_1 education

gen education_some_high_school = 0
replace education_some_high_school = 1 if education == 8
label var education_some_high_school "Education: Some High School"

gen education_high_school_graduate = 0
replace education_high_school_graduate = 1 if education == 4
label var education_high_school_graduate "Education: High School Graduate"

gen education_technical_training = 0
replace education_technical_training = 1 if education == 9
label var education_technical_training "Education: Technical/Trade/Vocational School"

gen education_some_college = 0
replace education_some_college = 1 if education == 7
label var education_some_college "Education: Some College"

gen education_associate = 0
replace education_associate = 1 if education == 1
label var education_associate "Education: Associate Degree"

gen education_bachelor = 0
replace education_bachelor = 1 if education == 2
label var education_bachelor "Education: Bachelor Degree"

gen education_graduate = 0
replace education_graduate = 1 if education == 3 | education == 5 | education == 6
label var education_graduate "Education: Graduate Degree or Higher"

********** political view

encode political_view, gen(political_view_1)
drop political_view
rename political_view_1 political_view

gen poli_view_v_c = 0
replace poli_view_v_c = 1 if political_view == 5
label var poli_view_v_c "Very Conservative"

gen poli_view_c = 0
replace poli_view_c = 1 if political_view == 1
label var poli_view_c "Conservative"

gen poli_view_m = 0
replace poli_view_m = 1 if political_view == 3
label var poli_view_m "Moderate"

gen poli_view_l = 0
replace poli_view_l = 1 if political_view == 2
label var poli_view_l "Liberal"

gen poli_view_v_l = 0
replace poli_view_v_l = 1 if political_view == 6
label var poli_view_v_l "Very Liberal"

gen poli_view_n_a = 0
replace poli_view_n_a = 1 if political_view == 4
label var poli_view_n_a "Prefer not to answer"

********** familiarity with patents

encode fami_patent, gen(fami_patent1)
drop fami_patent
rename fami_patent1 fami_patent

tabulate fami_patent, gen(fami_patent)

rename fami_patent1 fami_patent_e_f
label var fami_patent_e_f "Extremely Familiar with Patent"

rename fami_patent2 fami_patent_m_f
label var fami_patent_m_f "Moderately Familiar with Patent"

rename fami_patent3 fami_patent_n_f
label var fami_patent_n_f "Not Familiar with Patent"

rename fami_patent4 fami_patent_s_f
label var fami_patent_s_f "Slightly Familiar with Patent"

rename fami_patent5 fami_patent_v_f
label var fami_patent_v_f "Very Familiar with Patent"

*********** familiarity level with assigned product

encode fami_product, gen(fami_product_1)
drop fami_product
rename fami_product_1 fami_product


************* ad category
encode ad_category, gen(ad_category_1)
drop ad_category
rename ad_category_1 ad_category
label var ad_category "Assigned Ad (Category of Costs)"

************ product type
encode product_type, gen(product_type_1)
drop product_type
rename product_type_1 product_type

label var product_type "Assigned Product"

********** assigned ad type
encode ad_assigned, gen(ad_assigned_1)
drop ad_assigned
rename ad_assigned_1 ad_assigned
label var ad_assigned "Assigned Ad Type"

gen ad_1 = 0
replace ad_1 = 1 if ad_assigned == 1 | ad_assigned == 2 | ad_assigned == 3 

gen ad_2 = 0
replace ad_2 = 1 if ad_assigned == 4 | ad_assigned == 5 | ad_assigned == 6

gen ad_3 = 0
replace ad_3 = 1 if ad_assigned == 7 | ad_assigned == 8 | ad_assigned == 9

gen ad_4 = 0
replace ad_4 = 1 if ad_assigned == 10 | ad_assigned == 11 | ad_assigned == 12

gen ad_5 = 0
replace ad_5 = 1 if ad_assigned == 13 | ad_assigned == 14 | ad_assigned == 15

gen ad_6 = 0
replace ad_6 = 1 if ad_assigned == 16 | ad_assigned == 17 | ad_assigned == 18


append using "/Users/andyyuan/Library/CloudStorage/Dropbox/Derek patent project/data/data_clean_1.dta"

* generate log willingness to pay
gen log_wtp = log(wtp+1)

save "/Users/andyyuan/Library/CloudStorage/Dropbox/Derek patent project/data/data_clean.dta", replace



































