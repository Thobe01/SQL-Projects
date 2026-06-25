/*Creating database */
create database Library_anychare;

use library_anychare;

/*Create the table "Branch" and insert the following records. */
create table branch (
Branch_no varchar(4) primary key,
Manager_id varchar(4),
Branch_address varchar(50),
Contact_no varchar(15)
);

insert into branch values 
('B001', 'M101', '1 Peter Mokaba Road', '+2719988676'),
('B002', 'M102', '6 Windemere Road', '+2719988677'),
('B003', 'M103', '7 Soldiers Way', '+27319988678'),
('B004', 'M104', '3 Miriam Makeba Ave', '+27212988679'),
('B005', 'M105', '9 Bulwer St', '+27873988680');

/*Create the table "Employee" and insert the following data */
create table employee (
Emp_id varchar(4) primary key,
Emp_name varchar(50),
Branch_no varchar(4),
Position varchar(15), 
Salary decimal(10,2),
foreign key(Branch_no) references Branch(Branch_no)
);

insert into employee values
('E101', 'John Craig', 'B002', 'Manager', 60000.00),
('E102', 'Mandla Mabaso', 'B001', 'Clerk', 45000.00),
('E103', 'Zama Dlamini', 'B003', 'Librarian', 55000.00),
('E104', 'Mlondi Nzama', 'B004', 'Assistant', 40000.00),
('E105', 'Sarah Brown', 'B001', 'Assistant', 42000.00),
('E106', 'Sasha Michael', 'B002', 'Assistant', 43000.00),
('E107', 'Michael Drewsbury', 'B001', 'Manager', 62000.00),
('E108', 'Asanda Ncube', 'B003', 'Clerk', 46000.00),
('E109', 'Ayanda Mbatha', 'B003', 'Librarian', 57000.00),
('E110', 'Sifiso Ndaba', 'B003', 'Assistant', 41000.00),
('E111', 'Buhle Nyaba', 'B003', 'Manager', 65000.00);

/*Create table “Customer” and insert the following data */
create table customer (
Customer_Id varchar(4),
Customer_name varchar(50),
Customer_address varchar(80),
Reg_date date,
Primary key(Customer_id)
);

insert into customer values
('C101', 'Mandla Dube', '123 Main St', '2021-05-15'),
('C102', 'Eddie Cross', '456 Elm St', '2021-06-20'),
('C103', 'Anele Malinga', '789 Oak St', '2021-07-10'),
('C104', 'Eric Don', '567 Pine St', '2021-08-05'),
('C105', 'Evans Murphy', '890 Maple St', '2021-09-25'),
('C106', 'Thobeka Jali', '234 Cedar St', '2021-10-15'),
('C107', 'Zandile Dlamini', '345 Walnut St', '2021-11-20'),
('C108', 'Thandeka Ndlovu', '456 Birch St', '2021-12-10'),
('C109', 'Ivy Brown', '567 Oak St', '2022-01-05'),
('C110', 'Jack Wilson', '678 Pine St', '2022-02-25');

/*Create table “IssueStatus” and insert the following data */
create table issuestatus (
Issue_Id varchar(5) primary key,
Issued_cust varchar(4) foreign key references customer(customer_id),
Issued_book_name varchar(100),
Issue_date date,
Isbn_book varchar(200)
);

insert into issuestatus values
('IS101', 'C101', 'The Catcher in the Rye', '2023-05-01', '978-0-553-29698-2'),
('IS102', 'C102', 'The Da Vinci Code', '2023-05-02', '978-0-7432-4722-4'),
('IS103', 'C103', '1491: New Revelations of the Americas Before Columbus', '2023-05-03', '978-0-7432-7357-1'),
('IS104', 'C104', 'Sapiens: A Brief History of Humankind', '2023-05-04', '978-0-307-58837-1'),
('IS105', 'C105', 'The Diary of a Young Girl', '2023-05-05', '978-0-375-41398-8');

/*Create the table “ReturnStatus” and insert the following data */
create table returnstatus (
Return_id varchar(5) primary key,
Return_cust varchar(4) foreign key references Customer(customer_id), 
Return_book_name varchar(100),
Return_date date,
isbn_book2 varchar(20) foreign key references books(isbn),
);

insert into returnstatus values
('RS101', 'C101', 'The Catcher in the Rye', '2023-06-06', '978-0-553-29698-2'),
('RS102', 'C102', 'The Da Vinci Code', '2023-06-07', '978-0-7432-4722-4'),
('RS103', 'C105', 'The Diary of a Young Girl', '2023-06-08', '978-0-375-41398-8'),
('RS104', 'C108', 'The Histories', '2023-06-09', '978-0-14-044930-3'),
('RS105', 'C110', 'A Game of Thrones', '2023-06-10', '978-0-09-957807-9');

/*Create table “Books” and insert the following data */
create table books (
ISBN varchar(20) primary key,
Book_title varchar(100),
Category varchar(20),
Rental_Price decimal(10,2),
Status varchar(3), 
Author varchar(50),
Publisher varchar(100)
);

insert into books values
('978-0-553-29698-2', 'The Catcher in the Rye', 'Classic', 7.00, 'yes', 'J.D. Salinger', 'Little, Brown and Company'),
('978-0-330-25864-8', 'Animal Farm', 'Classic', 5.50, 'yes', 'George Orwell', 'Penguin Books'),
('978-0-14-118776-1', 'One Hundred Years of Solitude', 'Literary Fiction', 6.50, 'yes', 'Gabriel Garcia Marquez', 'Penguin Books'),
('978-0-525-47535-5', 'The Great Gatsby', 'Classic', 8.00, 'yes', 'F. Scott Fitzgerald', 'Scribner'),
('978-0-141-44171-6', 'Jane Eyre', 'Classic', 4.00, 'yes', 'Charlotte Bronte', 'Penguin Classics'),
('978-0-307-37840-1', 'The Alchemist', 'Fiction', 2.50, 'yes', 'Paulo Coelho', 'HarperOne'),
('978-0-679-76489-8', 'Harry Potter and the Sorcerers Stone', 'Fantasy', 7.00, 'yes', 'J.K. Rowling', 'Scholastic'),
('978-0-7432-4722-4', 'The Da Vinci Code', 'Mystery', 8.00, 'yes', 'Dan Brown', 'Doubleday'),
('978-0-09-957807-9', 'A Game of Thrones', 'Fantasy', 7.50, 'yes', 'George R.R. Martin', 'Bantam'),
('978-0-393-05081-8', 'A Peoples History of the United States', 'History', 9.00, 'yes', 'Howard Zinn', 'Harper Perennial'),
('978-0-19-280551-1', 'The Guns of August', 'History', 7.00, 'yes', 'Barbara W. Tuchman', 'Oxford University Press'),
('978-0-307-58837-1', 'Sapiens: A Brief History of Humankind', 'History', 8.00, 'yes', 'Yuval Noah Harari', 'Harper Perennial'),
('978-0-375-41398-8', 'The Diary of a Young Girl', 'History', 6.50, 'yes', 'Anne Frank', 'Bantam'),
('978-0-14-044930-3', 'The Histories', 'History', 5.50, 'yes', 'Herodotus', 'Penguin Classics'),
('978-0-393-91257-8', 'Guns, Germs, and Steel: The Fates of Human Societies', 'History', 7.00, 'yes', 'Jared Diamond', 'W. W. Norton & Company'),
('978-0-7432-7357-1', '1491: New Revelations of the Americas Before Columbus', 'History', 6.50, 'yes', 'Charles C. Mann', 'Vintage Books');

/*List the employee names and their respective salaries in descending order of salary.*/
select emp_name, salary from employee order by salary desc;

/*Display the total number of books in each category.*/
select category, count(isbn) as NumberofBooks from books
group by category;

/*Retrieve the employee names and their positions for the employees whose 
salaries are above R50,000.*/
select emp_name, position from employee 
where salary > 50000;

/*Retrieve the book title of all books that have a title containing the 
word history */
select book_title from books where book_title like '%History%'; 

/*Using a procedure and JOIN, retrieve the branch numbers along with the number of 
employees for branches having more than 3 employees.*/
go
create procedure emp_branch
as
select b.branch_no, count(e.emp_id) as NumberofEmployees from employee e 
join branch b on e.Branch_no = b.Branch_no
group by b.branch_no having count(e.emp_id) > 3;
go

exec emp_branch;

/*Create a view to retrieve the book title, category, and rental price of all 
available books. */
create view avail_books
as
select book_title, category, rental_price from books
where isbn not in 
	(select isbn_book from issuestatus);

create view availbooks
as
select book_title, category, rental_price from books where status ='yes';

/*Using JOIN, write a procedure to retrieve the book titles and the corresponding 
customers who have been issued with books */
go
create procedure cust_books
as
select i.issued_book_name, c.customer_name from issuestatus i
join customer c on c.customer_id = i.Issued_cust 
go

exec cust_books;

/*Using JOIN, write a procedure to display the names of customers who have been 
issued with books in the month of June 2023. */
go
create procedure issued
as
select c.customer_name from customer c join issuestatus i
on i.issued_cust = c.customer_id
where issue_date like '2023-06-%';
go

go
create procedure issued_ver2
as
select c.customer_name from customer c join issuestatus i
on i.issued_cust = c.customer_id
where issue_date >= '2023-06-01' and issue_date <= '2023-06-30';
go

/*Using CASE, write a procedure to change the status of any book to ‘yes’ given 
its isbn code */
create procedure changestatus @bookisbn varchar(20)
as
update books set status =
case
when isbn = @bookisbn then 'no'
else status
end
go

exec changestatus '978-0-09-957807-9';

/*Create a view to list the customer names who registered before 2022-01-01 and 
have not been issued with any books yet. Include a subquery. */
go
create view cust_not_issued
as
select customer_name from customer where reg_date < '2022-01-01' 
and customer_id not in 
	(select issued_cust from issuestatus);


select * from cust_not_issued; 
select * from books;
select * from issuestatus;
select * from returnstatus;
select * from customer;