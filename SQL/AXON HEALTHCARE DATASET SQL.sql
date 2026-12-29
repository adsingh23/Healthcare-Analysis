CREATE DATABASE axon_healthcare_analytics;
use axon_healthcare_analytics;

select * from doctors;
select * from labtest;
select * from patients;
select * from treatment;
select * from visits;

#1. TOTAL PATIENT COUNT 
select count(`ï»¿Patient ID`) as Total_Patients
from patients;

#2. TOTAL DOCTOR COUNT 
select 
count(`ï»¿Doctor ID`) as Total_Doctors
from doctors;

#3. TOTAL VISIT COUNT 
select 
count(`ï»¿Visit ID`) as Total_Visits
from visits;

#4. AVG AGE OF PATIENT
select 
CONCAT(ROUND(avg(Age),2), "%") as Avg_Age
from patients;

#5. TOP 5 DIAGNOSIS CONDITIONS 
SELECT
    Diagnosis
from visits
group by Diagnosis
order by Diagnosis
	LIMIT 5;
    
#6
select Gender,
count(*) as Total_Count,
concat(round(avg(Age),2), "%") As Avg_Age
from patients
group by gender;

#7 TOTAL PATIENT FROM CITY,STATE AND COUNTRY
SELECT distinct
country,
state,
city,
count(*) as Total_Patient
FROM patients
group by city, state, country
order by city, state, country;
    
    
#8. FOLLOW UP REQUIRED 
SELECT `Follow Up Required`,
concat(round(count(*) *100/10000,2),"%") as Follow_Up_Rate
FROM visits
group by `Follow Up Required`;


#9. TREATMENT COST PER VISIT (AVG) 
SELECT
    ROUND(AVG(`Total Episode Cost ($)`), 2) AS Avg_Treatment_Cost_Per_Visit
FROM treatment;

#10. TOTAL LAB TEST CONDUCTED
SELECT COUNT(`ï»¿Lab Result ID`) AS Total_Lab_Test
FROM labtest;

#11. PERCENTAGE OF ABNORMAL LAB RESULT 
SELECT `Test Result`,
concat(round(count(*) *100/10000,2),"%") as Lab_Result
FROM labtest
group by `Test Result`
limit 1,1;

#12. DOCTOR WORKLOAD (AVG PATIENTS PER DOCTOR) 
SELECT
concat(ROUND((SELECT COUNT(*) FROM patients)/(SELECT COUNT(*) FROM doctors),2), "%") AS Avg_Patients_Per_Doctor;