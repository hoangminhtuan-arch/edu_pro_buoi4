create database edupro;

use edupro;

-- tạo bảng

create table teachers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(10,2) not null check (salary > 0)
);

create table courses (
    id int primary key auto_increment,
    course_name varchar(100) not null,
    teacher_id int,
    credits int not null check (credits > 0),
    tuition decimal(10,2) not null check (tuition >= 0),
    foreign key (teacher_id) references teachers(id)
);
create table students (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    dob date not null,
    gender enum('male', 'female') not null
);

create table enrollments (
    id int primary key auto_increment,
    student_id int not null,
    course_id int not null,
    date date not null,
    score decimal(4,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

-- thêm dữ liệu

insert into teachers (full_name, salary) values
('nguyen van a - it', 1000),
('tran thi b - business', 1200),
('le van c - it', 1100);

insert into courses (course_name, teacher_id, credits, tuition) values
('database fundamentals', 1, 3, 500),
('web development', 1, 4, 700),
('business analysis', 2, 3, 600),
('marketing basics', 2, 2, 400),
('advanced programming', 3, 4, 800),
('ai introduction', null, 3, 900); 

insert into students (full_name, dob , gender) values
('student 1', '2000-01-01', 'male'),
('student 2', '2001-02-02', 'female'),
('student 3', '2000-03-03', 'male'),
('student 4', '2002-04-04', 'female'),
('student 5', '2001-05-05', 'male'),
('student 6', '2000-06-06', 'female'),
('student 7', '2002-07-07', 'male'),
('student 8', '2001-08-08', 'female'),
('student 9', '2000-09-09', 'male'),
('student 10', '2002-10-10', 'female');

insert into enrollments (student_id, course_id, date, score) values
(1,1,'2025-01-01',8.5),
(2,1,'2025-01-02',7.0),
(3,2,'2025-01-03',9.0),
(4,2,'2025-01-04',null), 
(5,3,'2025-01-05',6.5),
(6,3,'2025-01-06',7.5),
(7,4,'2025-01-07',8.0),
(8,4,'2025-01-08',null), 
(9,5,'2025-01-09',9.5),
(10,5,'2025-01-10',8.5),
(1,6,'2025-01-11',7.0),
(2,6,'2025-01-12',6.0),
(3,1,'2025-01-13',8.0),
(4,3,'2025-01-14',7.5),
(5,2,'2025-01-15',8.5);


-- update 

update teachers
set salary = salary * 1.10
where full_name like '%it%';

-- Yc1
select c.id as course_id, c.course_name, t.full_name as teacher_name
from courses c
left join teachers t on c.teacher_id = t.id;

-- yc2

select *
from students
where year(dob) = 2005;

-- yc 3
select s.id as student_id, s.full_name, e.score
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
where c.course_name = 'web development'
order by e.score desc;

-- yc4

select s.full_name as student_name, c.course_name, t.full_name as teacher_name
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
left join teachers t on c.teacher_id = t.id;

-- yc5

select t.full_name as teacher_name, count(c.id) as total_courses
from teachers t
left join courses c on t.id = c.teacher_id
group by t.id, t.full_name;

-- yc6

select c.id as course_id, c.course_name, count(e.id) * c.tuition as total_revenue
from courses c
left join enrollments e on c.id = e.course_id
group by c.id, c.course_name, c.tuition;

-- yc7

select s.full_name, count(distinct e.course_id) as total_courses
from enrollments e
join students s on e.student_id = s.id
group by s.id, s.full_name
having count(distinct e.course_id) >= 3;

-- yc8

select c.id as course_id, c.course_name, avg(e.score) as avg_score
from courses c
join enrollments e on c.id = e.course_id
where e.score is not null
group by c.id, c.course_name
having avg(e.score) < 5.0;

-- yc9
select *
from students
where dob > (
    select dob
    from students
    where id = 1
);

-- yc10

select s.id as student_id, s.full_name, e.score
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
where c.course_name = 'tieng anh giao tiep'
and e.score = (
    select max(e2.score)
    from enrollments e2
    join courses c2 on e2.course_id = c2.id
    where c2.course_name = 'tieng anh giao tiep'
);

-- yc11
select *
from students s
left join enrollments e on s.id = e.student_id
where e.id is null;

-- yc 12

-- xóa enrollments
delete from enrollments
where course_id = (
    select id from courses where course_name = 'triet hoc'
);
-- xóa course
delete from courses
where course_name = 'triet hoc';