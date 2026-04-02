-- nivel 1
-- tab hr.countries --
select * from hr.countries;

select country_name 
  from hr.countries;

select country_name 
  from hr.countries 
 where region_id = 20;

-- tab hr.departments
select * from  hr.departments;

-- tab hr.employees
select * from hr.employees;

select first_name, last_name, salary 
  from hr.employees 
 where salary > 5000;

select first_name, last_name, salary 
  from hr.employees 
 where salary < 3000;

select first_name, hire_date 
  from hr.employees 
 where hire_date > to_date('2005-01-01', 'yyyy-mm-dd');

select first_name, commission_pct 
  from hr.employees 
 where commission_pct is not null;

select first_name, manager_id 
  from hr.employees 
 where manager_id is null;

select first_name, manager_id 
  from hr.employees 
 where manager_id is not null;

select first_name, department_id 
  from hr.employees 
 where department_id = 50;


-- nivel 2 --
-- tab hr.employees
select first_name, last_name, salary 
  from hr.employees
 where salary between 3000 and 5000;

select first_name 
  from hr.employees
 where first_name like 'A%';

select last_name 
  from hr.employees
 where last_name like '%s';

select first_name, email 
  from hr.employees
 where email like '%SK%';

select first_name, salary,department_id 
  from hr.employees
 where salary > 5000 
   and department_id = '60';

select first_name,department_id 
  from hr.employees
 where department_id != '30';

-- tab hr.contries --
select country_name 
  from hr.countries
 where country_name like '%United%';

-- tab hr.departments --
select department_name 
  from hr.departments
 where manager_id is not null;

-- tab hr.deployees --
select first_name,salary,commission_pct 
  from hr.employees
 where salary > 10000
    or commission_pct = '0.2';

select first_name,salary
  from hr.employees
 order by salary desc;

-- nivel 3 --
-- 1 funcionarios + departamento --
select first_name,last_name,department_name 
  from hr.employees e
  join hr.departments d 
    on e.department_id = d.department_id;

-- 2 funcionarios + cargo --
select first_name,last_name,job_title 
  from hr.employees e
  join hr.jobs j 
    on e.job_id = j.job_id;

-- 3 funcionarios + cidade --
select first_name,last_name,city 
  from hr.employees e
  join hr.departments d 
    on e.department_id = d.department_id
  join hr.locations l 
    on d.location_id = l.location_id;

-- 4 departamentos + cidades --
select department_name,city 
  from hr.departments d
  join hr.locations l 
    on d.location_id = l.location_id;

-- 5 funcionarios + departamento + cidade --
select first_name,last_name,department_name,city 
  from hr.employees e
  join hr.departments d 
    on e.department_id = d.department_id
  join hr.locations l 
    on d.location_id = l.location_id;

-- 6 funcionarios + pais --
select first_name,last_name,country_name 
  from hr.employees e
  join hr.departments d 
    on e.department_id = d.department_id
  join hr.locations l 
    on d.location_id = l.location_id
  join hr.countries c 
    on l.country_id = c.country_id;

-- 7 funcionarios + regiao --
select first_name,last_name,region_name 
  from hr.employees e
  join hr.departments d 
    on e.department_id = d.department_id
  join hr.locations l 
    on d.location_id = l.location_id
  join hr.countries c 
    on l.country_id = c.country_id
  join hr.regions r 
    on c.region_id = r.region_id;

-- 8 historico de cargos + funcionario --
select first_name,jh.JOB_ID,start_date,end_date 
  from hr.employees e
  join hr.job_history jh 
    on e.employee_id = jh.employee_id;


-- 9 historico com nome do cargo --
select first_name,last_name,job_title,start_date,end_date 
  from hr.employees e
  join hr.jobs j 
    on e.job_id = j.job_id
  join hr.job_history jh 
    on e.employee_id = jh.employee_id;

-- 10 funcionarios + gerentes --
select first_name,last_name,manager_id 
  from hr.employees;