/*select salary,first_name ,
ceil(salary*0.037) as bonus_ammount,
salary+ceil(salary*0.037) as total_salary_after_bonus
from hr.employees*/
/*select  EMAIL,
CONCAT (EMAIL,'@gmail.com') as full_email
from hr.employees*/
--Bütün JOB_TITLE daxilində boşluqları _ ilə əvəz et.
/*select Job_title ,
replace(job_title,' ','_')
from hr.jobs*/
--Task 4: Əgər JOB_TITLE daxilində rəqəm olarsa, hamısını ulduza çevir.
/*select job_title,
replace(job_title,'0123456789','**********') as NONUM
from hr.jobs */
/*select FIRST_NAME || ' ' || LAST_NAME AS FULL_NAME,
  TRANSLATE(first_name || ' ' || last_name,
              'aeiouAEIOU',
              '**********') AS masked_fullname
from hr.employees*/
-- İşçidən “Username” yarat. Regulasiya tələb edir ki, sistemdə username belə olsun:
-- ilk 2 hərf + soyaddan son 3 hərf + salary-nin son 2 rəqəmi
/*select first_name,last_name,salary,
substr(first_name,1,2) || substr(last_name,-3)|| substr(salary,-2)
from hr.employees */
SELECT
    job_title,
    SUBSTR(
        TRANSLATE(REPLACE(job_title, ' ', ''),
        'aeiouAEIOU', '**********'),
        1,
        4
    ) AS job_code
FROM hr.jobs;
--Employees cədvəlində first_name sütununda a hərfi olan və maaşı 5000-dən çox olan işçiləri seç. 
--Əgər last_name 6 hərfdən çoxdursa, 
--Long Last Name, əks halda Short Last Name kateqoriyası yaradılsın.
