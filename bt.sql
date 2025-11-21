create database Training_Management;
use Training_Management;

create table course(
	course_id char(10) primary key,
    course_name varchar(100),
    category varchar(100),
    start_date date,
    end_date date,
    fee int
);
create table student(
	student_id char(10) primary key,
    student_full_name varchar(150) not null,
    student_email varchar(255) unique,
    student_phone varchar(15) unique,
    student_dob date,
    gender enum('male', 'female', 'other')
);

create table enrollment(
	enrollment_id int primary key auto_increment,
    student_id char(10),
    foreign key (student_id) references student(student_id),
    course_id char(10),
    foreign key (course_id) references course(course_id),
    enroll_date date,
    enrollment_status enum('confirmed', 'cancelled', 'pending'),
    slot_count int not null default(1)
);

create table payment(
	payment_id int primary key auto_increment,
    enrollment_id int not null,
    foreign key (enrollment_id) references enrollment(enrollment_id),
    payment_method enum('credit card', 'bank transfer', 'cash'),
    payment_amount float,
    payment_date date,
    payment_status enum('success', 'failed', 'pending')
);


insert into course(course_id,course_name,category,start_date,end_date,fee)
values
('0001','toán','hihi','2015/02/12','2051/09/13',1000),
('0002','văn','haha','1997/11/12','2015/01/23',100000),
('0003','anh','hehe','2025/11/25','2025/02/05',100000000),
('0004','lý','hoho','2013/04/10','2221/09/11',1000123489),
('0005','hoá','kkk','2115/02/15','3051/03/23',100);
select * from course;


insert into student(student_id,student_full_name,student_email,student_phone,student_dob,gender)
values
('h0001','justin randall timberlake','hellobbihihi81@gmail.com','0972364738','1981/01/03','male'),
('h0002','martin edwards','tintok8@gmail.com','0934164738','2008/03/20','male'),
('h0003','rachel anne mcadams','uhmok@gmail.com','0972364398','1978/11/17','female'),
('h0004','olala olele','hihi@gmail.com','0972927738','1414/12/01','female'),
('h0005','adudu','bbboy@gmail.com','0979374738','1435/11/14','male');
select * from student;


insert into enrollment(enrollment_id,student_id,course_id,enroll_date,enrollment_status,slot_count)
values
('001','h0001','0001','2015/08/12','pending','1'),
('002','h0002','0002','2015/08/12','confirmed','1'),
('003','h0003','0003','2015/08/12','confirmed','1'),
('004','h0004','0004','2015/08/12','pending','1'),
('005','h0005','0005','2015/08/12','cancelled','1');
select * from enrollment;


insert into payment(payment_id,enrollment_id,payment_method,payment_amount,payment_date,payment_status)
values
('100','001','cash','10000','2018/02/23','success'),
('200','002','cash','10000','2018/02/23','failed'),
('300','003','credit card','10000','2018/02/23','success'),
('400','004','credit card','10000','2018/02/23','success'),
('500','005','cash','10000','2018/02/23','success');
select * from payment;

update payment
set payment_status = 'success'
where payment_amount > 0
  and payment_method = 'credit card'
  and payment_date < current_date;

update payment
set payment_status = 'pending'
where payment_method = 'bank transfer'
  and payment_amount < 100
  and payment_date < current_date;
  
  set sql_safe_updates = 0;
  
delete from payment
where payment_status = 'pending'
  and payment_method = 'cash';
  




