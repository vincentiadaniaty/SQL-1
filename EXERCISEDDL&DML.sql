-- Mengambil semua data dari tabel employees
-- Kata semua diwakili oleh tanda asterik (*)
select *
from learningdqlab.live_session.employees;

-- Mengambil first_name dan last_name dari tabel employees
select 
first_name, 
last_name 
from learningdqlab.live_session.employees;

-- Mengurutkan data dengan ORDER BY
select first_name
from learningdqlab.live_session.employees
order by first_name;

select first_name
from learningdqlab.live_session.employees
order by first_name desc;

-- Ambil kolom job_title, max_salary
-- Diurutkan secara alphabet berdasarkan job_title
-- Dan diurutkan dari yang terbesar untuk max_salary
select job_title, max_salary
from learningdqlab.live_session.jobs
order by job_title, max_salary desc; 

-- Jika ingin membuat tabel baru
create table learningdqlab.live_session.contoh as 
select job_title, max_salary
from learningdqlab.live_session.jobs
order by job_title, max_salary desc; 