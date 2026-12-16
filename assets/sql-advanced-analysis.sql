
-- 1. EMPLOYEES cədvəlindən 
--    A) ilk sətri əldə edən sorğunu yazın. 
 select * from employees
 order by employee_id asc
 fetch next 1 rows only
--    B) Son sətri əldə edən sorğunu yazın
 select * from employees
 order by employee_id desc
 fetch next 1 rows only
    
-- 2. Aşağıdakı sorğudan istifadə edərək hər qrup üçün ən yüksək əmək haqqını qaytaran sorğu yazın. Sorğunun nəticəsi aşağıdakı 
--    formatda olmalıdır:
      _ _ _ _ _ _ _ _ 
     |senior | junior|
     |50000  | 30000 |
     |_ _ _ _|_ _ _ _| 
     
     with 
    candidates as (select 1 as id, 'junior' as position, 10500 as salary from dual
                   union all
                   select 2, 'senior', 15000 from dual  
                   union all
                   select 3, 'senior', 35000 from dual
                   union all
                   select 4, 'junior', 8000 from dual 
                   union all
                   select 5, 'senior', 30000 from dual
                   union all
                   select 6, 'senior', 25000 from dual
                   union all
                   select 7, 'junior', 30000 from dual
                   union all
                   select 8, 'senior', 50000 from dual
                   union all
                   select 9, 'senior', 30000 from dual
                   union all
                   select 10, 'junior', 7000 from dual
                   union all
                   select 11, 'junior', 8000  from dual
                   union all
                   select 12, 'senior', 33000 from dual
                   union all
                   select 13, 'junior', 5000  from dual
                   union all
                   select 14, 'senior', 47000 from dual
                   union all
                   select 15, 'junior', 12000 from dual)
select Max(case when position='senior' then salary end) as senior,
       max(case when position='junior' then salary end) as junior
from candidates
  
  
-- 3. Yuxarıdakı(ikinci tapşırıqdakı) sorğudan istifadə edərək əmək haqqı gözləntisini göstərən sorğunu yazın. Əmək haqqı
--    gözləntisini göstərən məlumatı ayrıca sütun şəklində göstərilməlidir. Əmək haqqı gözləntisi 0 - 10000 arasında 10k,
--    10001 - 20000 arası 20k, 20001 - 30000 arası 30k, 30001 - 40000 arası 40k və 40000 dən yuxarı isə 50k olaraq qiymət-
--    ləndirilsin. 
     with 
    candidates as (select 1 as id, 'junior' as position, 10500 as salary from dual
                   union all
                   select 2, 'senior', 15000 from dual  
                   union all
                   select 3, 'senior', 35000 from dual
                   union all
                   select 4, 'junior', 8000 from dual 
                   union all
                   select 5, 'senior', 30000 from dual
                   union all
                   select 6, 'senior', 25000 from dual
                   union all
                   select 7, 'junior', 30000 from dual
                   union all
                   select 8, 'senior', 50000 from dual
                   union all
                   select 9, 'senior', 30000 from dual
                   union all
                   select 10, 'junior', 7000 from dual
                   union all
                   select 11, 'junior', 8000  from dual
                   union all
                   select 12, 'senior', 33000 from dual
                   union all
                   select 13, 'junior', 5000  from dual
                   union all
                   select 14, 'senior', 47000 from dual
                   union all
                   select 15, 'junior', 12000 from dual)
select  c.*,
case when salary between 0 and 10000 then '10K'
     when salary between 10001 and 20000 then '20K'
     when salary between 20001 and 30000 then '30K'
     when salary between 30001 and 40000 then '40K'
     else '50K'
     end as Gozlenti
from candidates c
          
-- 4. Aşağıdakı natural join vasitəsilə yazılan sorğunun nəticəsi ilə eyni nəticəni əldə edən alternativ sorğunu yazın.
      select emp.first_name,
             emp.last_name,
             his.end_date
        from employees emp natural join job_history his;


select e.first_name,
       e.last_name,
       j.end_date
from employees e
Join job_history j ON e.employee_id=j.employee_id
and  e.job_id=j.job_id
and  e.department_id=j.department_id
  
--  5.  
Emp_Id  Emp_name  Salary  Manager_Id
10    Anil     50000    18
11    Vikas    75000    16
12    Nisha    40000    18
13    Nidhi    60000    17
14    Priya    80000    18
15    Mohit    45000    18
16    Rajesh   90000    
17    Raman    55000    16
18    Santosh  65000    17

Yuxarıdakı cədvələ əsasən aşağıdakı nəticəni qaytaran sorğunu yazın 
Manager_Id     Manager   Average_Salary_Under_Manager
   16        Rajesh             65000
   17        Raman              62500
   18        Santosh            53750   

with cust_info as 
(select '10' as Emp_id, 'Anil' as Emp_name , '50000' as salary, '18' as Manager_id from dual
union all
select '11' , 'Vikas' , '75000' , '16'  from dual
union all
select '12','Nisha','40000','18' from dual
union all 
select '13','Nidhi','60000','17'  from dual
union all
select '14','Priya','80000','18'  from dual
union all
select '15','Mohit','45000','18' from dual
union all
select '16','Rajesh','90000', null from dual
union all
select '17', 'Raman', '55000', '16' from dual
union all
select '18','Santosh','65000','17' from dual)

select m.manager_id,
       c.emp_name as Manager,
       AVG(c.salary) as Average_salary_under_manager
from cust_info c
Join cust_info m ON m.manager_id=c.emp_id
group by m.manager_id, c.emp_name

-- 6. CATEGORY cədvəli. Bu cədvəldə staj üzrə kateqoriyalar saxlanılır. 
       
      CATEGORY_ID     CATEGORY_NAME
      -----------     -------------
        0000          Ali təhsil 
        0001          Hərbi xidmət 
        0002          İxtisas artırma 
        0003          İş fəaliyyəti 
     
     ABOUT_SERVICES cədvəli. Bu cədvəldə staj haqqında məlumatlar saxlanılır.
     
     CATEGORY_ID     START_DATE     END_DATE
      -----------    ------------   --------          
        0000           01.09.1980   01.06.1985  
        0001           10.07.1985   10.07.1987 
        0002           01.09.1987   01.09.1990
        0003           01.10.1990   01.10.2006
        
    Yuxardakı iki cədvəldəki məlumatlara əsasən aşağıda qeyd edilən məlumatları ekrana çıxardan sorğunu yazın. Hər iki 
    cədvəl üzrə ortaq sütun CATEGORY_ID sütunudur. 
    
    ali_təhsil(il)|hərbi_xidmət(il)|ixtisas_artirma(il)|iş_fəaliyyəti(il)|unimi_staj(il)
    --------------|----------------|-------------------|-----------------|---------------  
                  |                |                   |                 |     
     
with category as 
(select '0000' as category_id, 'Ali təhsil' as CATEGORY_NAME from dual
union all
select '0001','Hərbi xidmət' from dual
union all
select '0002', 'İxtisas artırma' from dual 
union all
select '0003', 'İş fəaliyyəti' from dual),

services as 
(select '0000' as category_id, To_date('01.09.1980','dd.mm.yyyy') as start_date, to_date('01.06.1985','dd.mm.yyyy') as end_date from dual
union all
select '0001',To_date('10.07.1985','dd.mm.yyyy'),To_date('10.07.1987','dd.mm.yyyy') from dual
union all
select '0002',To_date('01.09.1987','dd.mm.yyyy'),To_date('01.09.1990','dd.mm.yyyy') from dual
union all
select '0003',To_date('01.10.1990','dd.mm.yyyy'),To_date('01.10.2006','dd.mm.yyyy') from dual)

select 
Sum(case when c.category_id='0000' then months_between(s.end_date,s.start_date) / 12 else 0 end) as ali_tehsil,
Sum(case when c.category_id='0001' then months_between(s.end_date,s.start_date) / 12 else 0 end) as herbi_xidmet,
Sum(case when c.category_id='0002' then months_between(s.end_date,s.start_date) / 12 else 0 end) as ixtisas_artirma,
Sum(case when c.category_id='0003' then months_between(s.end_date,s.start_date) / 12 else 0 end) as İş_fəaliyyəti,
Sum(months_between(s.end_date,s.start_date) / 12) as Staj
from  services s
join category c ON c.category_id=s.category_id


--7.Job_history cedvelinde ishcilerin ishe qebul ve ishden cixma tarixleri var. 
--Ishcilerin ishden cixma iline gore sayini hesablayan sorgu yazin. (Her bir ilde nece ishci ishden cixib). 
--Onlarin pesheleri de eks olunmalidir neticede. Netice ishci sayina gore azalan sirada duzulmelidir. 
--Reportda il, JOB_ID, hemin ilde hemin job_id-de nece ishci ishi terk etdiyi gosterilmelidir.

select job_id,
       extract(year from end_date) as il,
       count(*) as say
from job_history
where end_date is not null
group by job_id, extract(year from end_date)
order by say desc

