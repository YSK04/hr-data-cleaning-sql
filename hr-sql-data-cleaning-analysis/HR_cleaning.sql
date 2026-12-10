select gender
from hr;

alter table hr
change column ï»¿id emp_id varchar(20) null;

update hr
set birthdate = case
    when birthdate like '%/%' then date_format(str_to_date(birthdate, '%m/%d/%y'), '%y-%m-%d')
    when birthdate like '%-%' then date_format(str_to_date(birthdate, '%m-%d-%y'), '%y-%m-%d')
    else birthdate
end;

update hr
set birthdate = date_sub(birthdate, interval 100 year)
where birthdate > curdate()
  and emp_id is not null;

alter table hr
modify birthdate date;

update hr
set hire_date = case
    when hire_date like '%/%' then date_format(str_to_date(hire_date, '%m/%d/%y'), '%y-%m-%d')
    when hire_date like '%-%' then date_format(str_to_date(hire_date, '%m-%d-%y'), '%y-%m-%d')
    else hire_date
end;

alter table hr
modify hire_date date;

update hr
set termdate = case
    when termdate is not null and trim(termdate) != ''
        then date(str_to_date(trim(termdate), '%y-%m-%d %h:%i:%s utc'))
    else '0000-00-00'
end
where emp_id is not null;

alter table hr
add age int;

update hr
set age = timestampdiff(year, birthdate, curdate())
where birthdate is not null
  and emp_id is not null;

alter table hr
modify age int
after birthdate;

select *
from hr;