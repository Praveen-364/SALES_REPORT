# Datasets used: employee_details.csv and Department_Details.csv
# Use subqueries to answer every question

create database employee;
use employee;
SELECT * FROM DEPARTMENT_DETAILS;
SELECT * FROM EMPLOYEE_DETAILS;

#Q1. Retrive employee_id , first_name , last_name and salary details of those employees whose salary is greater than the average salary of all the employees.

SELECT employee_id, first_name, last_name, salary as average_salary FROM EMPLOYEE_DETAILS
WHERE salary > (SELECT AVG(salary)  FROM EMPLOYEE_DETAILS);

#Q2. Display first_name , last_name and department_id of those employee where the location_id of their department is 1700.

SELECT e.employee_id, e.first_name, e.last_name, e.department_id, d.location_id
FROM employee_details AS e
JOIN department_details AS d ON e.department_id = d.department_id
WHERE d.location_id IN (SELECT location_id FROM department_details
WHERE location_id = '1700');

#Q3. From the table employees_details, extract the employee_id, first_name, last_name, job_id and department_id who work in  any of the departments of Shipping, Executive a0d Finance.

SELECT e.employee_id, e.first_name, e.last_name, e.job_id, e.department_id, d.department_name
FROM employee_details AS e
JOIN department_details AS d ON e.department_id = d.department_id
WHERE d.department_name IN (SELECT department_name FROM department_details
WHERE department_name IN ('shipping', 'executive', 'finance'));

#Q4. Extract employee_id, first_name, last_name,salary, phone_number and email of the CLERKS who earn more than the salary of any IT_PROGRAMMER.
 
SELECT employee_id, first_name, last_name, salary, phone_number, email,job_id FROM employee_details
WHERE job_id = 'st_CLERK' AND salary > any (SELECT salary FROM employee_details
WHERE job_id = 'IT_PROG');


#Q5. Extract employee_id, first_name, last_name,salary, phone_number, email of the AC_ACCOUNTANTs who earn a salary more than all the AD_VPs.

SELECT employee_id, first_name, last_name, salary, phone_number, email,job_id
FROM employee_details
WHERE job_id = 'AC_ACCOUNTANT' AND salary > all (SELECT salary FROM employee_details
WHERE job_id = 'AD_VP');

#Q6. Write a Query to display the employee_id, first_name, last_name, department_id of the employees who have been recruited in the recent half timeline since the recruiting begin. 
 
select employee_id, first_name, last_name, department_id,hire_date from EMPLOYEE_DETAILS 
WHERE hire_date > (SELECT MIN(hire_date) + (MAX(hire_date)- MIN(hire_date)) / 2
FROM employee_details);

#Q7. Extract employee_id, first_name, last_name, phone_number, salary and job_id of the employees belonging to the 'Contracting' department .

select  employee_id, first_name, last_name, phone_number, salary,job_id,department_id  from EMPLOYEE_DETAILS 
WHERE department_id in (SELECT department_id FROM department_details WHERE department_name = 'Contracting');

#Q8. Extract employee_id, first_name, last_name, phone_number, salary and job_id of the employees who does not belong to 'Contracting' department.

select  employee_id, first_name, last_name, phone_number, salary,job_id, department_id from EMPLOYEE_DETAILS 
WHERE department_id not in (SELECT department_id FROM department_details WHERE department_name = 'Contracting');

#Q9. Display the employee_id, first_name, last_name, job_id and department_id of the employees who were recruited first in the department.

select  employee_id, first_name, last_name, job_id, department_id,hire_date  FROM employee_details e
WHERE hire_date = (SELECT MIN(hire_date) FROM employee_details
WHERE department_id = e.department_id);

#Q10. Display the employee_id, first_name, last_name, salary and job_id of the employees who earn maximum salary for every job.

SELECT employee_id, first_name, last_name, salary, job_id,
(SELECT MAX(salary) FROM employee_details e2 WHERE e2.job_id = e1.job_id) AS max_salary_for_job
FROM employee_details e1
WHERE salary = (SELECT MAX(salary) FROM employee_details
WHERE job_id = e1.job_id );


