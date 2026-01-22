------EASY---------------------------------------------------------------
---Q1. Show first name, last name, and gender of patients whose gender is 'M'---
SELECT
  first_name,
  last_name,
  gender
FROM patients
WHERE gender = 'M';

---Q2.Show first name and last name of patients who does not have allergies. (null)--
SELECT
  first_name,
  last_name
FROM patients
WHERE allergies IS null;

---Q3. Show first name of patients that start with the letter 'C'--
select first_name
from patients
where first_name like 'C%';

---Q4. Show first name and last name of patients that weight within the range of 100 to 120 (inclusive)--
select
  first_name,
  last_name
from patients
where weight between 100 AND 120;

---Q5. Update the patients table for the allergies column. If the patient's allergies is null then replace it with 'NKA'---
update patients
set allergies = 'NKA'
Where allergies IS null;

---Q6. Show first name and last name concatinated into one column to show their full name.---
select
  concat(first_name, " ", last_name) as FULL_Name
FRom patients;

---Q7. Show first name, last name, and the full province name of each patient.
---Example: 'Ontario' instead of 'ON'
select
  first_name,
  last_name,
  province_name
FROM patients
  join province_names ON province_names.province_id = patients.province_id;

---Q8.Show how many patients have a birth_date with 2010 as the birth year.---
select count(birth_date)
from patients
where birth_date LIKE '%2010%';

---Q9. Show the first_name, last_name, and height of the patient with the greatest height.--
select
  first_name,
  last_name,
  height
from patients
order by height desc
limit 1;

---Q10. Show all columns for patients who have one of the following patient_ids:1,45,534,879,1000---
select *
from patients
where
  patient_id in (1, 45, 534, 879, 1000);

---Q11. Show the total number of admissions--
Select
  count(patient_id) as total_admissions
from admissions;

---Q12.Show all the columns from admissions where the patient was admitted and discharged on the same day.---
Select *
from admissions
where admission_date = discharge_date;

---Q13.Show the patient id and the total number of admissions for patient_id 579.---
select
  patient_id,
  count(patient_id) as total_admissions
FROm admissions
where patient_id is 579;

---Q14.Based on the cities that our patients live in, show unique cities that are in province_id 'NS'.---
SElect DISTINCT(city) as unique_cities from patients where province_id is 'NS';

---Q15.Write a query to find the first_name, last name and birth date of patients who has height greater than 160 and weight greater than 70---
select first_name, last_name, birth_date from patients where height > 160 and weight > 70;

---Q16. Write a query to find list of patients first_name, last_name, and allergies where allergies are not null and are from the city of 'Hamilton'---
select first_name, last_name, allergies  from patients where city is 'Hamilton' and allergies is not null;


-----------------MEDIUM-------------------------------------------------------------------------------

SELECT *
FROM
  patients;
  
---Q17. Show unique birth years from patients and order them by ascending.--
select
  distinct(year(birth_date)) as birth_year
from patients
order by year(birth_date) asc;

---Q18. Show unique first names from the patients table which only occurs once in the list.
--For example, if two or more people are named 'John' in the first_name column then don't include their name in the output list. If only 1 person is named 'Leo' then include them in the output.
Select first_name
from patients
group by first_name
having count(*) = 1;

---Q19. Show patient_id and first_name from patients where their first_name start and ends with 's' and is at least 6 characters long.--
select
  patient_id,
  first_name
from patients
where first_name like 's%____%s';

---Q20. Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia'.
---Primary diagnosis is stored in the admissions table.
select
  p.patient_id,
  p.first_name,
  p.last_name
from patients as p
  join admissions as a on p.patient_id = a.patient_id
where diagnosis is 'Dementia';

---Q21. Display every patient's first_name.Order the list by the length of each name and then by alphabetically.---
select first_name
from patients
order by
  len(first_name),
  first_name;

---Q22. Show the total amount of male patients and the total amount of female patients in the patients table.
--Display the two results in the same row.
SELECT (
    select Count(gender)
    FROm patients
    Where gender is 'M'
  ) as male_count, (
    SELECT Count(gender)
    From patients
    Where
      gender is 'F'
  ) as Female_count 

---Q23. Show first and last name, allergies from patients which have allergies to either 'Penicillin' or 'Morphine'. Show results ordered ascending by allergies then by first_name then by last_name.--

SELECT
  first_name,
  last_name,
  allergies
from patients
where
  allergies = 'Penicillin'
  oR allergies = 'Morphine'
order by
  allergies,
  first_name,
  last_name;

---Q24. Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.--
select
  patient_id,
  diagnosis
from admissions
group by
  patient_id,
  diagnosis
having count(*) > 1;

---Q25. Show the city and the total number of patients in the city.Order from most to least patients and then by city name ascending.--
select
  city,
  count(patient_id) as num_patients
from patients
group by city
order by
  num_patients desc,
  city asc;

---Q26. Show first name, last name and role of every person that is either patient or doctor.
--The roles are either "Patient" or "Doctor"
select
  first_name,
  last_name,
  'patient' AS role
from patients
union all
select
  first_name,
  last_name,
  'Doctor' AS role
from
  doctors ---Q27. Show all allergies ordered by popularity. Remove NULL values from query.--
select
  allergies,
  count(*) as total_diagnosis
from patients
where allergies is not null
group by allergies
ORDER by total_diagnosis desc;

---Q28. Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date.---
Select
  first_name,
  last_name,
  birth_date
from patients
where
  year(birth_date) between 1970 and 1979
order by birth_date asc;

---Q29. We want to display each patient's full name in a single column. Their last_name in all upper letters must appear first, then first_name in all lower case letters. Separate the last_name and first_name with a comma. Order the list by the first_name in decending order
--EX: SMITH,jane
select
  concat(upper(last_name), ",", lower(first_name)) as new_name_format
from patients
order by first_name desc;

---Q30. Show the province_id(s), sum of height; where the total sum of its patient's height is greater than or equal to 7,000.---
select
  province_id,
  SUm(height) as sum_height
from patients
group by province_id
having sum_height >= 7000;

select *
from (
    select
      province_id,
      SUM(height) as sum_height
    FROM patients
    group by province_id
  )
where sum_height >= 7000;

---Q31.Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni'
SElECT
  max(weight) - min(weight) as weight_delta
from patients
where last_name like 'Maroni';


---Q32. Show all of the days of the month (1-31) and how many admission_dates occurred on that day. Sort by the day with most admissions to least admissions.
select
  day(admission_date) as day_number,
  count(*) as number_of_admissions
from admissions
group by day(admission_date)
order by number_of_admissions desc;

---Q33. Show all columns for patient_id 542's most recent admission_date.
select *
from admissions
where patient_id = 542
limit
  1, 2;

SELECT *
FROM admissions
WHERE patient_id = 542
ORDER BY admission_date DESC
LIMIT 1;

---Q34. Show patient_id, attending_doctor_id, and diagnosis for admissions that match one of the two criteria:
--1. patient_id is an odd number and attending_doctor_id is either 1, 5, or 19.
--2. attending_doctor_id contains a 2 and the length of patient_id is 3 characters.
select
  patient_id,
  attending_doctor_id,
  diagnosis
from admissions
where
  (
    patient_id % 2 <> 0
    and attending_doctor_id in (1, 5, 19)
    or attending_doctor_id like '%2%'
    and len(patient_id) = 3
  );

---Q35. Show first_name, last_name, and the total number of admissions attended for each doctor.
--Every admission has been attended by a doctor.
SElect
  first_name,
  last_name,
  count(attending_doctor_id) as admissions_total
from doctors as d
  join admissions as a On d.doctor_id = a.attending_doctor_id
group by a.attending_doctor_id;

---Q36. For each doctor, display their id, full name, and the first and last admission date they attended.
select
  doctor_id,
  concat(first_name, " ", last_name) as full_name,
  min(admission_date) as first_admission_date,
  max(admission_date) as last_admission_date
FROM doctors d
  join admissions On admissions.attending_doctor_id = d.doctor_id
group by admissions.attending_doctor_id;

---Q37. Display the total amount of patients for each province. Order by descending.
select
  province_name,
  count(patient_id) as patient_count
from patients p
  join province_names pn on p.province_id = pn.province_id
group by province_name
order by patient_count desc;

---Q38. For every admission, display the patient's full name, their admission diagnosis, and their doctor's full name who diagnosed their problem.

select concat(p.first_name," ", p.last_name) as patient_name, a.diagnosis,
concat(d.first_name," ", d.last_name) as doctor_name from patients p
join admissions a on p.patient_id = a.patient_id
join doctors d on a.attending_doctor_id = d.doctor_id;

---Q39. display the first name, last name and number of duplicate patients based on their first name and last name.
--Ex: A patient with an identical name can be considered a duplicate.

select first_name, last_name, count(*) as num_of_duplicate 
from patients
group by first_name, last_name
having num_of_duplicate > 1;

---Q40. Display patient's full name,
/*height in the units feet rounded to 1 decimal,
weight in the unit pounds rounded to 0 decimals,
birth_date,
gender non abbreviated.

Convert CM to feet by dividing by 30.48.
Convert KG to pounds by multiplying by 2.205.*/

select
  concat(first_name, " ", last_name) as full_name,
  round(height/30.48, 1) as height_feet,
  round(weight*2.205, 0) as weight_pounds,
  birth_date,
  
  case 
  	when gender = 'M' then 'MALE'
    else 'FEMALE'
    End as gender_type
  
from patients;

---Q41.Show patient_id, first_name, last_name from patients whose does not have any records in the admissions table. (Their patient_id does not exist in any admissions.patient_id rows.)

SELECT
  patients.patient_id,
  first_name,
  last_name
from patients
where patients.patient_id not in (
    select admissions.patient_id
    from admissions
  )
  
  
SELECT
  patients.patient_id,
  first_name,
  last_name
from patients
  left join admissions on patients.patient_id = admissions.patient_id
where admissions.patient_id is NULL  


 ---Q42. Display a single row with max_visits, min_visits, average_visits where the maximum, minimum and average number of admissions per day is calculated. Average is rounded to 2 decimal places.
select
  max(no_admissions) as max_visits,
  min(no_admissions) as min_visits,
  round(avg(no_admissions), 2) as average_visits
from (
    select
      admission_date,
      count(*) as no_admissions
    from admissions
    group by admission_date
  );

-------------------------------------------------HARD---------------------------------------------------------------------

---Q43.Show all of the patients grouped into weight groups.
/*Show the total amount of patients in each weight group.
 Order the list by the weight group decending.
 
 For example, if they weight 100 to 109 they are placed in the 100 weight group, 110-119 = 110 weight group, etc.*/
select
  count(*) as patients_in_groups,
  floor(weight / 10) * 10 as weight_group
from patients
group by weight_group
order by weight_group desc;


---Q44. Show patient_id, weight, height, isObese from the patients table.
--Display isObese as a boolean 0 or 1.
--Obese is defined as weight(kg)/(height(m)2) >= 30.
--weight is in units kg.
--height is in units cm.
select
  patient_id,
  weight,
  height,
  (
    case
      when weight / power((height / 100.0), 2) >= 30 then 1
      else 0
    end
  ) as isObese
from patients;

---Q45. Show patient_id, first_name, last_name, and attending doctor's specialty.
--Show only the patients who has a diagnosis as 'Epilepsy' and the doctor's first name is 'Lisa'
--Check patients, admissions, and doctors tables for required information.
select
  p.patient_id,
  p.first_name as patient_first_name,
  p.last_name as patient_last_name,
  d.specialty as attending_doctor_specialty
from patients p
  join admissions a on a.patient_id = p.patient_id
  join doctors d on d.doctor_id = a.attending_doctor_id
where
  a.diagnosis is 'Epilepsy'
  and d.first_name is 'Lisa';

---Q46.All patients who have gone through admissions, can see their medical documents on our site. Those patients are given a temporary password after their first admission. Show the patient_id and temp_password.
--The password must be the following, in order:
--1. patient_id
--2. the numerical length of patient's last_name
--3. year of patient's birth_date
select
  p.patient_id,
  concat(
    p.patient_id,
    len(p.last_name),
    year(p.birth_date)
  ) as temp_password
from patients p
  join admissions a on p.patient_id = a.patient_id
group by p.patient_id;

---Q47. Each admission costs $50 for patients without insurance, and $10 for patients with insurance. All patients with an even patient_id have insurance.
--Give each patient a 'Yes' if they have insurance, and a 'No' if they don't have insurance. Add up the admission_total cost for each has_insurance group.

select has_insurance,sum(admission_cost) as admission_total
from
(
   select patient_id,
   case when patient_id % 2 = 0 then 'Yes' else 'No' end as has_insurance,
   case when patient_id % 2 = 0 then 10 else 50 end as admission_cost
   from admissions
)
group by has_insurance;


SELECT 
CASE WHEN patient_id % 2 = 0 Then 
    'Yes'
ELSE 
    'No' 
END as has_insurance,
SUM(CASE WHEN patient_id % 2 = 0 Then 
    10
ELSE 
    50 
END) as cost_after_insurance
FROM admissions 
GROUP BY has_insurance;

---Q48. Show the provinces that has more patients identified as 'M' than 'F'. Must only show full province_name--

Select pr.province_name 
from patients p join 
province_names pr on p.province_id = pr.province_id 
group by pr.province_name
having 
	count(case when p.gender = 'M' then 1 end )>
    count(case when p.gender = 'F' then 1 end )

---Q49. We are looking for a specific patient. Pull all columns for the patient who matches the following criteria:
-- First_name contains an 'r' after the first two letters.
-- Identifies their gender as 'F'
-- Born in February, May, or December
-- Their weight would be between 60kg and 80kg
-- Their patient_id is an odd number
-- They are from the city 'Kingston'
select *
from patients
where
  first_name like '%__r%'
  and gender = 'F'
  and month(birth_date) in (2, 5, 12)
  and weight between 60 and 80
  and patient_id % 2 <> 0
  and city = 'Kingston';


---Q50.Show the percent of patients that have 'M' as their gender. Round the answer to the nearest hundreth number and in percent form.
select concat(
    ROUND(
      (
        (
          select count(gender)
          from patients
          where
            gender is 'M'
        ) / cast(count(gender) as float)
      ),
      4
    ) * 100,
    '%'
  ) as percent_of_male_patients
from patients;


---Q51. For each day display the total amount of admissions on that day. Display the amount changed from the previous date.
select
  admission_date,
  count(admission_date) as admission_date,
  count(admission_date) - lag(count(admission_date)) over (
    order by
      admission_date
  ) as admission_count_change
from admissions
group by admission_date;

---Q52. Sort the province names in ascending order in such a way that the province 'Ontario' is always on top.

select province_name
from province_names
where province_name is 'Ontario'
union all
select province_name
from province_names
where province_name is not 'Ontario';

---Q53. We need a breakdown for the total amount of admissions each doctor has started each year. Show the doctor_id, doctor_full_name, specialty, year, total_admissions for that year.
select
  d.doctor_id,
  concat(d.first_name, " ", d.last_name) as full_name,
  d.specialty,
  year(a.admission_date) as selected_year,
  count(a.admission_date) as total_admissions
from doctors d
  join admissions a on d.doctor_id = a.attending_doctor_id
group by
  d.doctor_id,
  year(a.admission_date);


--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
-----------------------------------NorthWind------------------------------------------------------------------------------


---Q54. Show the category_name and description from the categories table sorted by category_name.
select
  category_name,
  description
from categories
order by category_name;

---Q55. Show all the contact_name, address, city of all customers which are not from 'Germany', 'Mexico', 'Spain'
select
  contact_name,
  address,
  city
from customers
where
  country not in ('Germany', 'Mexico', 'Spain');


---Q56. Show order_date, shipped_date, customer_id, Freight of all orders placed on 2018 Feb 26   

SELECT order_date, shipped_date, customer_id, freight 
FROM orders
where year(order_date) = 2018 and month(order_date) = 2 and day(order_date) = 26


---Q57. Show the employee_id, order_id, customer_id, required_date, shipped_date from all orders shipped later than the required date

SELECT employee_id, order_id, customer_id, required_date, shipped_date
FROM orders 
where required_date < shipped_date

---Q58. Show all the even numbered Order_id from the orders table

SELECT order_id from orders
where order_id%2 = 0


---Q59. Show the city, company_name, contact_name of all customers from cities which contains the letter 'L' in the city name, sorted by contact_name

SELECT city, company_name, contact_name
from customers
where city like '%L%'
order by contact_name

---Q60. Show the company_name, contact_name, fax number of all customers that has a fax number. (not null)

SELECT company_name, contact_name, fax
from customers
where fax not Null

---Q61. Show the first_name, last_name. hire_date of the most recently hired employee.

SELECT first_name, last_name, hire_date
from employees
order by hire_date desc
limit 1

---Q62. Show the average unit price rounded to 2 decimal places, the total units in stock, total discontinued products from the products table.

SELECT round(avg(unit_price), 2) as average_price,
sum(units_in_stock) as total_stock,
count(case when discontinued=true then 1 end ) as total_dis
from products

---Q63. Show the ProductName, CompanyName, CategoryName from the products, suppliers, and categories table

SELECT product_name, company_name, category_name
from products
join suppliers on products.supplier_id = suppliers.supplier_id
join categories on products.category_id = categories.category_id

---Q64. Show the category_name and the average product unit price for each category rounded to 2 decimal places.
SELECT category_name, round(avg(unit_price), 2)
from 
products join categories on products.category_id == categories.category_id
group by category_name

---Q65. Show the city, company_name, contact_name from the customers and suppliers table merged together.
---Create a column which contains 'customers' or 'suppliers' depending on the table it came from.

select city, company_name, contact_name , 'customers' as relationship 
from customers
union
select city, company_name, contact_name, 'suppliers' as relationship from  suppliers

---Q66. Show the total amount of orders for each year/month.

select year(order_date) as order_year,
month(order_date) as order_month, count(*)
from orders 
group by year(order_date), month(order_date)

---Q67. Show the employee's first_name and last_name, a "num_orders" column with a count of the orders taken, and a column called "Shipped" that displays "On Time" if the order shipped_date is less or equal to the required_date, "Late" if the order shipped late, "Not Shipped" if shipped_date is null.
--Order by employee last_name, then by first_name, and then descending by number of orders.

SELECT 
    e.first_name,
    e.last_name,
    COUNT(o.order_id) AS num_orders,
    CASE 
        WHEN o.shipped_date <= o.required_date THEN 'On Time'
        WHEN o.shipped_date > o.required_date THEN 'Late'
        WHEN o.shipped_date IS NULL THEN 'Not Shipped'
    END AS shipped
FROM employees e
JOIN orders o 
    ON e.employee_id = o.employee_id
GROUP BY 
    e.first_name,
    e.last_name,
    shipped
ORDER BY 
    e.last_name,
    e.first_name,
    num_orders DESC;

---Q68. Show how much money the company lost due to giving discounts each year, order the years from most recent to least recent. Round to 2 decimal places

SELECT 
    YEAR(o.order_date) AS order_year,
    ROUND(SUM(p.unit_price * od.quantity * od.discount), 2) AS discount
FROM orders o
JOIN order_details od 
    ON o.order_id = od.order_id
JOIN products p 
    ON od.product_id = p.product_id
GROUP BY 
    YEAR(o.order_date)
ORDER BY 
    order_year DESC;


