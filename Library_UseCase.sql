create database Library;

create table Library.Books(
	BookId int primary key,
    BookName varchar(20),
    BookAuthor varchar(20),
    BookCategory varchar(20)
);

create table Library.Students(
	StudentId int Primary key,
    StudentName varchar(15),
    StudentDept varchar(15)
);

create table Library.IssuedBooks(
	IssueId int primary key,
    IssueDate date,
    ReturnDate date default NULL,
    BookId int,
    StudentId int,
	foreign key (BookId) references Books(BookId),
    foreign key (StudentId) references Students(StudentId)
);

insert into Library.Books(BookId,BookName,BookAuthor,BookCategory)
values
(001,'Berserk','Sam','Manga'),
(002,'VagaBond','John','Manga'),
(003,'Jujutsu Kaisen','Haruka','Manga'),
(004,'Human Cell','Dr.Robert','Science'),
(005,'Pandemics','kim John','Science'),
(006,'Epidermics','Chaitanya','Science'),
(007,'World War','Willson','Social'),
(008,'The Revolution','Rockson','Social'),
(009,'The Geographics','DeLta','Social');

insert into Library.Students(StudentId,StudentName,StudentDept)
values
(101,'Sai Harshith','CSE'),
(102,'Suresh','CSE'),
(103,'Ramesh','CSE'),
(104,'Kamal','ECE'),
(105,'Sahith','ECE'),
(106,'Dhoni','Mech'),
(107,'Ayush','Civil'),
(108,'Abhishek','Civil');

insert into Library.IssuedBooks(IssueId,IssueDate,ReturnDate,BookId,StudentId)
values
(201,'2026-04-15',null,001,101),
(202,'2026-01-01','2026-01-15',002,101),
(203,'2025-07-07','2025-08-08',001,102),
(204,'2024-05-05',null,003,102),
(205,'2026-01-01',null,001,103),
(206,'2024-12-01','2025-01-10',007,103),
(207,'2026-03-01',null,009,104),
(208,'2023-08-08','2024-08-09',001,105),
(209,'2026-02-02',null,004,105),
(210,'2022-02-02','2023-03-03',001,106),
(211,'2026-03-09','2026-03-10',009,106),
(212,'2026-04-01',null,001,107);

use Library;

select students.StudentId,students.StudentName,Students.StudentDept 
from Students
inner join IssuedBooks on Students.StudentId=IssuedBooks.StudentId
where datediff(curdate(),IssuedBooks.IssueDate)>14
and IssuedBooks.ReturnDate is null;

select Books.BookCategory,count(*) as Popularity
from Books
inner join IssuedBooks on Books.BookId=IssuedBooks.BookId
group by Books.BookCategory;

Alter table Students
Add column Status varchar(10) default 'Active'; 

update Students
set Status='InActive'
where StudentId not in ( select distinct StudentId from IssuedBooks where IssueDate >= date_sub(curdate(),interval 3 year));

select * from Books;
select * from Students;
select * from IssuedBooks;