USE master;
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'ecommerceDB')
BEGIN
    ALTER DATABASE ecommerceDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ecommerceDB;
END
GO
CREATE DATABASE ecommerceDB;
GO
USE ecommerceDB;
GO
--table1
create table users(
User_id int primary key identity (1,1),
Full_name nvarchar (255) not null,
email nvarchar (255) unique not null,
password_hash nvarchar (500) not null,
phone_number nvarchar (15),
is_deleted bit default 0,
created_at datetime default getdate(),
updated_at datetime null
);

--table2
create table addresses(
address_id int primary key identity (1,1),
User_id int foreign key references users(user_id),
adress_type nvarchar(20),
country nvarchar(100),
city nvarchar(100),
street nvarchar(100),
postal_code nvarchar (100),
is_default bit default 0,
is_deleted bit default 0,
created_at datetime default getdate(),
updated_at datetime null
);

--table 3
create table categories(
category_id int primary key identity(1,1),
category_name nvarchar(100) not null,
description nvarchar(500),
is_deleted bit default 0,
created_at datetime default getdate(),
updated_at datetime null
);

--table4
create table products(
product_id int primary key identity (1,1),
category_id int foreign key references categories(category_id),
product_name nvarchar(255) not null,
slug nvarchar(255),
price decimal (12,2) not null check (price>=0),
is_deleted bit default 0,
created_at datetime default getdate(),
updated_at datetime null
);

--table5
create table cart_items(
cart_item_id int primary key identity (1,1),
user_id int foreign key references users(user_id),
product_id int foreign key references products(product_id),
quantity int default 1 check (quantity>0),
created_at datetime default getdate(),
updated_at datetime null
);

--table6
create table orders(
order_id int primary key identity(1,1),
user_id int foreign key references users(user_id),
shipping_address_id int foreign key references addresses(address_id),
order_date datetime default getdate(),
total_amount decimal (20,2),
shipping_cost decimal(12,2),
discount_amount decimal(12,2),
status nvarchar(50),
is_deleted BIT DEFAULT 0,
created_at DATETIME DEFAULT GETDATE(),
updated_at DATETIME NULL
);

--table7
create table order_items(
order_item_id int primary key identity (1,1),
order_id int foreign key references orders(order_id),
product_id int foreign key references products(product_id),
quantity INT NOT NULL,
unit_price DECIMAL(18,2) NOT NULL, 
discount_per_item DECIMAL(18,2) DEFAULT 0,
is_deleted BIT DEFAULT 0,
created_at DATETIME DEFAULT GETDATE(),
updated_at DATETIME NULL
);


--table8
CREATE TABLE payments (
    payment_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT UNIQUE FOREIGN KEY REFERENCES orders(order_id),
    payment_method NVARCHAR(50),
    payment_status NVARCHAR(50),
    amount DECIMAL(18,2),
    transaction_id NVARCHAR(255),
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME NULL
);

--table9
CREATE TABLE reviews (
    review_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES users(user_id),
    product_id INT FOREIGN KEY REFERENCES products(product_id),
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment NVARCHAR(1000),
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME NULL
);

--table10
CREATE TABLE wishlist (
    wishlist_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES users(user_id),
    product_id INT FOREIGN KEY REFERENCES products(product_id),
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME NULL
);

insert into users (Full_name ,email,password_hash,phone_number)
values('lujain','lujainmajid@gmail.com','loly_pass','0785964433'),
        ('hanan','hananothman@gmail.com','hanona_pass','0788314974'),
        ('heba','hebaessa@gmail.com','habaa_pass','0787863340'),
        ('laila','lailaali@gmail.com','lol_pass','0779699215'),
        ('leen','leenanas@gmail.com','lolo_pass','0799620270');

insert into addresses (User_id,adress_type,country,city,street)
values(1,'home','jordan','balqaa','alreda st'),
        (2,'home','jordan','amman','akhdar st'),
        (3,'home','jordan','balqaa','basha st'),
        (4,'home','jordan','amman','zarqa st'),
        (5,'home','jordan','amman','leen st');

insert into categories(category_name,description)
values ('electronics','smartphones laptops and more devices'),
        ('accessories','phone cases and more');

insert into categories (category_name) 
values ('Apple Phones'), ('Huawei Phones'), ('Older iPhones'), ('Budget Phones'), ('New Arrivals');


insert into products(category_id ,product_name, price)
values (1,'iphone 15 pro max','600'),
        (2,'huwaui','300'),
        (1,'iphone 11 pro max','400'),
        (4,'infinix','300'),
        (1,'iphone 16','550');

insert into orders(user_id, shipping_address_id,total_amount,status)
values(1,1,600,'deliverd');

insert into order_items(order_id ,product_id,quantity,unit_price)
values(1,1,1,600);
SELECT product_id, product_name FROM products;

insert into  reviews(user_id, product_id, rating, comment) 
values (1, 1, 5, 'excellent product');


insert into  wishlist(user_id, product_id) 
values (2, 2);


--update
update products
set price=580
where product_id=2;

--soft delete
update products
set is_deleted=1
where product_id=4;

select orders.order_id,users.full_name,users.email,orders.total_amount,orders.status
from orders
inner join users on orders.user_id=users.User_id;

select product_name,price
from products
where is_deleted=0
order by price desc;

select products.product_name ,avg(CAST(reviews.rating as float)) as avg_rating
from products
left join reviews on products.product_id=reviews.product_id
group by products.product_name;

select users.Full_name,products.product_name
from wishlist
inner join users on wishlist.user_id=users.User_id
inner join products on wishlist.product_id=products.product_id
where users.User_id=2;

select users.Full_name, sum(orders.total_amount) as total
from users
left join orders on users.User_id=orders.user_id
group by users.Full_name;

select product_name ,price
from products 
where price between 300 and 550;

select top 5 order_id ,order_date ,total_amount, status
from orders 
order by order_date desc;
