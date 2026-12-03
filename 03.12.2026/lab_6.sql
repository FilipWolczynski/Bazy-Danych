#zadanie1
select avg(pensja) as srednia_pensja
from EMPLOYEE;

select
job_position_id,
avg(pensja) as srednia_pensja,
count(*) as liczba_pracownikow
from EMPLOYEE
group by JOB_POSITION_ID


select DEPARTMENT_ID,
avg(year(current_date) - year(birth_date)) as sredni_wiek
	from EMPLOYEE
group by DEPARTMENT_ID;

#zadanie2
select department_id,
sum(pensja) as laczna_pensja
from EMPLOYEE
group by DEPARTMENT_ID 
order by laczna_pensja desc;

select job_position_id,
avg(pensja) as srednia_pensja
from EMPLOYEE
group by JOB_POSITION_ID
having count(*) >= 3 and avg(pensja)  > 3000;


select department_id,
count(distinct pensja) as liczba_roznych_pensji
from EMPLOYEE
group by department_id
having count(*) > 4
order by liczba_roznych_pensji asc;

#zadanie3

create table department as select * from company_2025.DEPARTMENT;
create table job_position as select * from company_2025.JOB_POSITION;

select d.department_name as nazwa,
count(e.EMPLOYEE_NAME) as liczba_pracownikow
from department d
left join EMPLOYEE e on d.department_id = e.department_id
group by d.department_id, d.department_name;

select d.department_name as nazwa,
concat(e.first_name, '_', e.last_name) as pracownik
from department d
join EMPLOYEE e on d.department_id = e.department_id
order by d.department_name;


#zadanie4

select last_name
from EMPLOYEE
natural join job_position 
where year(birth_date) between 1990 and 1999;

select e.first_name,
e.last_name
from EMPLOYEE e
join job_position jp on e.job_position_id = jp.job_position_id
where jp.first_name = 'magazynier'
order by e.BIRTH_DATE desc 
limit 5;


select c1.short_name as klient_1,
c2.short_name as klient_2
from CLIENT c1
join CLIENT c2 on c1.client_id = c2.client_id - 5;


#zadanie5


