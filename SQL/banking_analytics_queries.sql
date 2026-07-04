create database Banking_Loan_Analytics;

use Banking_Loan_Analytics;

SHOW CREATE TABLE banking_loan_analytics_final;
select count(*) from banking_loan_analytics_final;

select * from banking_loan_analytics_final
limit 10;

-- Filling Missing Values  
UPDATE banking_loan_analytics_final
SET OCCUPATION_TYPE = 'Unknown'
WHERE OCCUPATION_TYPE IS NULL
   OR OCCUPATION_TYPE = '';

-- Portfolio Overview Queries

-- 1.Total Customers
select count(*) as `TOTAL Customers`
from banking_loan_analytics_final;

-- 2.Average Default Rate
select round(avg(Target) * 100, 2) as `Default Rate`
from banking_loan_analytics_final;

-- 3.Total Loan Amount
select round(sum(AMT_Credit),2) as `Total Loan Amount`
from banking_loan_analytics_final;

-- 4.Average Loan Amount
select round(avg(AMT_CREDIT),2) as `Average Loan Amount`
from banking_loan_analytics_final;

-- 5.Average Customer Income
select round(avg(AMT_INCOME_TOTAL),2) as `Average Customer Income`
from banking_loan_analytics_final;

-- 6.Total Outstanding Debt
select round(sum(Total_debt),2) as `Total Debt`
from banking_loan_analytics_final;

-- 7.Total Active Loans
select round(sum(active_loan_count),2) as `Total Active Loan`
from banking_loan_analytics_final;

-- 8.Previous Approval Rate
select round(avg(approval_rate)*100,2) as `Previous Approval Rate`
from banking_loan_analytics_final;


-- Customer Demographics Analysis

-- 9.Default Rate By Gender
select code_gender,count(*) as `Total Customers`,sum(target) as Defaulters, round(avg(target)*100,2) as `Default Rate`
from banking_loan_analytics_final
group by code_gender
order by `Default Rate` desc;

-- 10.Default Rate By Age Group
select AGE_GROUPS , count(*) as `Total Customers`, round(avg(target)*100,2) as `Default Rate`
from banking_loan_analytics_final
group by AGE_GROUPS
order by AGE_GROUPS;

-- 11.Default Rate By Income Group
select income_group , count(*) as `Total Customers` ,round(avg(target)*100,2) as `Default Rate`
from banking_loan_analytics_final
group by income_group 
order by `Default Rate` desc;

-- 12.Default Rate By Education
select Name_Education_Type , count(*) as `Total Customers` , round(avg(target)*100,2) as `Default Rate`
from banking_loan_analytics_final
group by name_education_type 
order by `Default Rate` desc;

-- 13.Default Rate By Occupation
select Occupation_Type , count(*) as `Total Customers` ,round(avg(target)*100,2) as `Default Rate`
from banking_loan_analytics_final
group by Occupation_type
order by `Default Rate`; -- ---------------------------------

-- 14.Default RAte By Family Status
select Name_Family_Status, count(*) as `Total Customers` , round(avg(target)*100,2) as `Default Rate`
from banking_loan_analytics_final
group by Name_Family_Status
order by `Default RAte`;

-- 15.Default Rate By Housing Type
select Name_Housing_Type , count(*) as `Total Customers`, round(avg(target)*100,2) as `Default Rate`
from banking_loan_analytics_final
group by Name_Housing_Type 
order by `Default Rate`;


-- Credit Portfolio & Bureau Analysis

-- 16.Active Loans By Customers 
select Has_Existing_Debt ,count(*) as Customers
from banking_loan_analytics_final
group by Has_Existing_Debt;

-- 17.Average Outstanding Debt by Age Group
select Age_Groups , round(avg(Total_debt),2) as `Average Debt`
from banking_loan_analytics_final
group by Age_Groups
order by Age_Groups;

-- 18.Debt Utilization By Credit Score
select Credit_Score_Group , round(avg(`Debt_Utilization_Ratio`),3) as `Debt Utilization`
from banking_loan_analytics_final
group by Credit_Score_Group;

-- 19.Customers with Highest Outstanding Debt
select SK_ID_CURR, AMT_INCOME_TOTAL,TOTAL_DEBT
from banking_loan_analytics_final
order by TOTAL_DEBT desc
limit 10;

-- 20.Credit Exposure by Income Group
select Income_Group, round(avg(Credit_Exposure_Ratio),2) as `Average Credit Exposure`
from banking_loan_analytics_final
group by Income_Group;

-- 21.Overdue Amount Analysis
select Credit_Score_Group ,round(avg(Total_Overdue_Amount),2) as `Average Overdue`
from banking_loan_analytics_final
group by Credit_Score_Group
order by `Average Overdue`;

-- 22.Active Loan Distribution
SELECT
    ACTIVE_LOAN_COUNT,
    COUNT(*) AS Customers
FROM banking_loan_analytics_final
GROUP BY ACTIVE_LOAN_COUNT
ORDER BY ACTIVE_LOAN_COUNT;


-- Previous Lending Analysis

-- 23.Previous Applications by Age Group
select Age_Groups, round(avg(Prev_Applications_Count),2) as `Prevous Application Count`
from banking_loan_analytics_final
group by Age_Groups;

-- 24.Approval Rate By Income Group
select Income_Group, round(avg(Approval_rate)*100,2) as `Approval Rate`
from banking_loan_analytics_final
group by Income_Group;

-- 25.Customers with Most Previous Applications
select SK_ID_CURR, Prev_Applications_Count
from banking_loan_analytics_final
order By Prev_Applications_count desc
limit 10;

-- 26.Previous Refusal Analysis
select Has_Previous_Refusal,count(*) as Customers,round(avg(Target)*100,2) as Default_Rate
from banking_loan_analytics_final
group by Has_Previous_Refusal;

-- 27.Average Previous Credit
select Credit_Score_Group , round(avg(Avg_Prev_Credit),2) as `Previous Credit`
from banking_loan_analytics_final
group by Credit_Score_Group;

-- 28.Previous Credit VS Current Credit 
select round(avg(Avg_Prev_Credit),2) as `Previous Credit`, round(avg(Amt_Credit),2) as `Current Credit`
from banking_loan_analytics_final;


-- Installment & Payment Behavior

-- 29.Average Late Payment Rate by Credit Score
select Credit_Score_Group, count(*) as Customers, round(avg(LAte_PAyment_Rate)*100,2) as `Late Payment Rate`
from banking_loan_analytics_final
group by Credit_Score_Group;

-- 30.Average Days Late by Age Group
select Age_Groups, round(avg(abs(Avg_Days_Late)),2) as `Average Late Days`
from banking_loan_analytics_final
group by Age_Groups;

-- 31.Late Payment Rate by Income Group
select Income_Group , round(avg(LAte_Payment_Rate)*100,2) as `Late PAyment Rate`
from banking_loan_analytics_final
group by Income_Group;

-- 32.Customers with the Highest Payment Delays
select SK_ID_CURR, Avg_Days_Late, MAx_Days_Late,LAte_Payment_Rate
from banking_loan_analytics_Final
order by Max_Days_Late desc
limit 10;

-- 33.Relationship Between Late Payments and Default
SELECT
    TARGET,
    COUNT(*) AS Customers,
    ROUND(AVG(abs(LATE_PAYMENT_RATE))* 100,2) AS Avg_Late_Payment_Rate,
    ROUND(AVG(abs(AVG_DAYS_LATE)),2) AS Avg_Days_Late
FROM banking_loan_analytics_final
GROUP BY TARGET;

-- 34.Payment Performance by Employment Group
SELECT
    EMPLOYEMENT_GROUP,
    ROUND(AVG(LATE_PAYMENT_RATE) * 100,2) AS Avg_Late_Payment_Rate,
    ROUND(AVG(abs(AVG_DAYS_LATE)),2) AS Avg_Days_Late
FROM banking_loan_analytics_final
GROUP BY EMPLOYEMENT_GROUP
ORDER BY Avg_Late_Payment_Rate DESC;

-- 35.High Risk Customer
SELECT
    SK_ID_CURR,
    CREDIT_SCORE_GROUP,
    AGE_GROUPS,
    TOTAL_DEBT,
    DEBT_UTILIZATION_RATIO,
    LATE_PAYMENT_RATE,
    AVG_DAYS_LATE,
    PREV_REFUSED_COUNT,
    TARGET
FROM banking_loan_analytics_final
WHERE
    LATE_PAYMENT_RATE > 0.50
    AND PREV_REFUSED_COUNT >= 1
    AND TOTAL_DEBT > (
        SELECT AVG(TOTAL_DEBT)
        FROM banking_loan_analytics_final
    )
ORDER BY TOTAL_DEBT DESC;