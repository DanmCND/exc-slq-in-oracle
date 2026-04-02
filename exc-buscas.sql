-- nivel 1
-- tab hr.countries --
select * from hr.countries;
select country_name from hr.countries;
select country_name from hr.countries where region_id = 20;

-- tab hr.departments
select * from  hr.departments;

-- tab hr.employees
select * from hr.employees;
select first_name, last_name, salary from hr.employees where salary > 5000;
select first_name, last_name, salary from hr.employees where salary < 3000;
select first_name, hire_date from hr.employees where hire_date > to_date('2005-01-01', 'yyyy-mm-dd');
select first_name, commission_pct from hr.employees where commission_pct is not null;
select first_name, manager_id from hr.employees where manager_id is null;
select first_name, manager_id from hr.employees where manager_id is not null;
select first_name, department_id from hr.employees where department_id = 50;

-- nivel 2 --
-- tab hr.employees
select first_name, last_name, salary from hr.employees where salary between 3000 and 5000;
select first_name from hr.employees where first_name like 'A%';
select last_name from hr.employees where last_name like '%s';
select first_name, email from hr.employees where email like '%SK%';
select first_name, salary,department_id from hr.employees where salary > 5000 and department_id = '60';
select first_name,department_id from hr.employees where department_id != '30';


-- tab hr.contries --
select country_name from hr.countries where country_name like '%United%';

-- tab hr.departments --
select department_name from hr.departments where manager_id is not null;

-- tab hr.deployees --
select first_name,salary,commission_pct from hr.employees where salary > 10000 or commission_pct = '0.2';
select first_name,salary from hr.employees order by salary desc;