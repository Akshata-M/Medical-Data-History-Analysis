use project_medical_data_history;

SHOW TABLES FROM project_medical_data_history;
select * from patients;
-- 1 Show first name, last name, and gender of patients who's gender is 'M':

     select first_name,last_name,gender from patients where gender="M";

-- 2 Show first name and last name of patients who does not have allergies.

select first_name,last_name from patients where allergies=null;

-- 3 Show first name of patients that start with the letter 'C’.

select first_name
from patients
where first_name like 'c%';

-- 4 Show first name and last name of patients that weight within the range of 100 to 120 (inclusive). 

select first_name,last_name from
patients where
weight>=100 and weight<=120;

-- 5. Update the patients table for the allergies column. 

		-- If the patient's allergies is null then replace it with 'NKA':
		-- Create a duplicate copy of the patients table
		-- so that the original table remains unchanged.
        -- Run the create table code only once
		CREATE TABLE patients_table_copy AS
		SELECT *
		FROM patients;
		-- Check the allergies column to determine whether
		-- blank values are NULL or empty strings.
		-- is_null = 1 means the value is NULL.
		-- length_value = 0 means the value is an empty string.
		SELECT allergies,
			   allergies IS NULL AS is_null,
			   LENGTH(allergies) AS length_value
		FROM patients_table_copy;

		-- Disable MySQL Safe Update Mode temporarily
		-- to allow the UPDATE statement.
		SET SQL_SAFE_UPDATES = 0;

		-- Replace empty values ('') in the allergies column
		-- with 'NKA' (No Known Allergies).
		UPDATE patients_table_copy
		SET allergies = 'NKA'
		WHERE allergies = '';

		-- Display the updated patients table to verify
		-- that the blank allergies values have been replaced with 'NKA'.
		SELECT *
		FROM patients_table_copy;
set sql_safe_updates = 0;

-- 6 Show first name and last name concatenated into one column to show their full name.
select first_name,last_name ,concat(first_name,last_name) as full_name from patients;

-- 7 Show first name, last name, and the full province name of each patient.
select p.first_name,p.last_name,pn.province_name from patients p left join province_names pn
	on p.province_id=pn.province_id;

-- 8 Show how many patients have a birth_date with 2010 as the birth year. 

select * from patients;
select count(patient_id) as count_patient 
	from patients
	where RIGHT(birth_date, 4)=2010;

-- 9 Show the first_name, last_name, and height of the patient with the greatest height. 

select first_name,last_name,
height
from patients
where height=(select max(height)
from patients);

-- 10 Show all columns for patients who have one of the following patient_ids: 1,45,534,879,1000. 

select * from patients
where patient_id in (1,45,534,879,1000);

-- 11 Show the total number of admissions. 

select count(admission_date)
as total_admissions
from admissions;

-- 12 Show all the columns from admissions where the patient was admitted and discharged on the same day

select * from admissions where admission_date=discharge_date;

-- 13 Show the total number of admissions for patient_id 579.

select count(patient_id) as total_number_of_admissions_for_patient_id_579 from admissions where patient_id=579;

-- 14 Based on the cities that our patients live in, show unique cities that are in province_id 'NS'?
select distinct(city) from patients
where province_id='NS';

-- 15 Write a query to find the first_name, last name and birth date of patients -- who have height more than 160 and weight more than 70

select first_name,last_name ,birth_date from patients  where height>160 and weight>70;

-- 16 Show unique birth years from patients and order them by ascending:

Select distinct year (birth_date)
 AS birth_year
from patients
order by birth_year ASC;

-- 17 Show unique first names from the patients table which only occurs once in the list.

select first_name FROM patients GROUP BY first_name HAVING COUNT(first_name) = 1;

-- 18 Show patient_id and first_name from patients . where their first_name start and ends with 's' and is at least 6 characters long. 

select patient_id, first_name FROM patients WHERE first_name LIKE 's%s' AND LENGTH(first_name) >= 6;

-- 19 Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia’.   -- Primary diagnosis is stored in the admissions table.

select patient_id,first_name,last_name from patients where patient_id in (select patient_id from admissions where diagnosis='Dementia');

-- 20  Display every patient's first_name. Order the list by the length of each name and then by alphabetically. 

select first_name from patients order by length(first_name),first_name;

-- 21 22 Show the total amount of male patients and the total amount of female patients in the patientstable. -- Display the two results in the same row.

select
(select count(gender) from patients where
gender = 'm') as male_count,
(select count(gender) from patients where
gender = 'f') as female_count;

-- 23 Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis. 

select p.patient_id,a.diagnosis
from patients p left join
admissions a
on p.patient_id =a.patient_id
group by p.patient_id,a.diagnosis
having count(a.diagnosis)>1;

-- 24 Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.

select city,count(patient_id) as total_patients
from patients
group by city
order by total_patients desc,city asc;

-- 25 Show first name, last name and role of every person that is either patient or doctor. The roles are either "patient" or "doctor’’

select first_name, last_name,'patient' from patients
union
select  first_name, last_name ,'doctor' from doctors;

-- 26 Show all allergies ordered by popularity. Remove NULL values from query. 

select allergies, count(*) as allergy_count
from patients
where allergies IS NOT NULL
group by allergies
order by count(allergies) asc;

-- 27 show all patient's first_name, last_name, and birth_date who were born in the 1970s decade.Sort the list starting from the earliest birth_date.

SELECT first_name, last_name, birth_date
FROM patients
WHERE YEAR(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date ASC;

-- 28  we want to display each patient's full name in a single column. Their last_name in all upper letters must appear first, then first_name in all lower case letters.Separate the 
-- last_name and first_name with a comma. Order the list by the first_name in decending order EX: SMITH,jane. 

select concat(upper(last_name),',',lower(first_name)) as 
	Patient_name from patients order by first_name desc;

-- 29 show the province_id(s), sum of height; where the total sum of its patient's height is greater than or equal to 7,000. 

select province_id,sum(height) 
from patients group by province_id,height having sum(height)>=7000;

-- 30 show the difference between the largest weight and smallest weight for patients with the last name ‘Maroni’.
       select max(weight) - min(Weight) as diff from patients where last_name='Maroni';

select max(weight) - min(Weight) as diff from patients where last_name='Maroni';

-- 31 show all of the days of the month (1-31) and how many admission_dates occurred on that day. Sort by the day with most admissions to least admissions. 

SELECT 
    DAY(admission_date) AS day_of_month,
    COUNT(*) AS admission_count
FROM admissions
GROUP BY DAY(admission_date)
ORDER BY admission_count DESC;
DESCRIBE admissions;

-- 32 show all of the patients grouped into weight groups. Show the total amount of patients in each weight group. Order the list by the weight group decending.
-- E.G. If they weight 100 to 109 they are placed in the 100 weight group, 110-119 = 110 weight group, etc. 

SELECT TRUNCATE(weight, -1) AS weight_group, COUNT(*) AS total_patients
FROM patients GROUP BY TRUNCATE(weight, -1) ORDER BY weight_group DESC;

-- 33  Show patient_id, weight, height, isobese from the patients table. Display isobese as a boolean 0 or 1. Obese is defined as weight(kg)/(height(m). 
-- Weight is in units kg. Height is in units cm. 

SELECT patient_id, height, weight, BMI,CASE 
WHEN BMI >= 30 THEN 1 ELSE 0 END AS isObese 
FROM (SELECT patient_id,height,weight,weight / POWER(height / 100, 2) AS BMI FROM patients) as p;

-- 34 Show patient_id, first_name, last_name, and attending doctor's specialty. Show only the patients who has a diagnosis as 'epilepsy' and the doctor's first name is 'lisa'. Check --patients, admissions, and doctors tables for required information.

select p.patient_id,p.first_name,p.last_name,d.specialty 
from patients p left join admissions a  
on p.patient_id= a.patient_id left join  doctors d on a.attending_doctor_id=d.doctor_id 
where a.diagnosis='Epilepsy' and d.first_name='Lisa';








