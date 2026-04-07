CREATE DATABASE OnlineStore;
GO
USE OnlineStore;
GO

CREATE Table users (
UserID int primary key,
UserName varchar(100),
);

alter table users 
add Email varchar(255) unique not null;

create table products (
ProductID int primary key,
ProductName varchar(100),
ProductPrice decimal(10,2) not null
);

create table orders(
OrderID int primary key,
UserID int ,
foreign key (UserID) references Users(UserID),
);

alter table orders 
add OrderDate datetime default getdate();

create table OrderProducts(
OrderID int,
ProductID int,
Quantity int,
primary key (OrderID,ProductID),
foreign key (OrderID) references Orders(OrderID),
foreign key (ProductID) references Products(ProductID)

);

create table categories(
CategoryID int primary key,
CategoryName varchar (100) not null,
);

alter table products 
add categoryID int;

alter table products
add constraint fk_ProductCategory
foreign key (CategoryID) references Categories(CategoryID);

create table employees (
EmployeeID int primary key ,
EmployeeName varchar(100) not null,
ManagerID int,
foreign key (ManagerID) references Employees (EmployeeID)
);

alter table Users 
add Phone varchar(20);

alter table Users
drop column phone;

alter table users 
alter column UserName varchar(200);

create table Costumers (
CostumerID int primary key,
CostumerName varchar(150) not null,
phone varchar(20),
);

create table payments (
paymentID int primary key ,
OrderID int foreign key references Orders(OrderID),
);

create table Students(
StudentID int primary key,
StudentName varchar(100),

);

create table Courses(
CourseID int primary key,
CourseTitle varchar(100) not null
);

create table StudentCourses(
StudentID int foreign key references Students(StudentID),
CourseID int foreign key references Courses(CourseID),
primary key (studentID,CourseID)
);

Create table logs(
LogID int primary key,
Message varchar(MAX),
LogTimestamp DATETIME default Getdate()
);

TRUNCATE TABLE Logs;

alter table students 
Drop Column StudentName;

Drop table logs;

CREATE TABLE IDGen (
    ID INT PRIMARY KEY IDENTITY(1,1)
);

create table test(
testID int primary key, 
TestNo int );

create table books(
BookID int primary key,
Booktitle varchar(100),
BookPrice int 
);

CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(100) NOT NULL
);

ALTER TABLE books
ADD AuthorID INT FOREIGN KEY REFERENCES Authors(AuthorID);

CREATE TABLE OnlyIDs (
    ID INT PRIMARY KEY
);

create table test2(
num int,
descripe text,
testdate date
);

create table test3(
ID int ,
testID varchar(100)
);

ALter table test3
add constraint testUQ unique (testid);