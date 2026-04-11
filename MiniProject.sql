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

create table categories(
category_id int primary key identity(1,1),
category_name nvarchar(100) not null,
description nvarchar(500),
is_deleted bit default 0,
created_at datetime default getdate(),
updated_at datetime null
);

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

create table cart_items(
cart_item_id int primary key identity (1,1),
user_id int foreign key references users(user_id),
product_id int foreign key references products(product_id),
quantity int default 1 check (quantity>0),
created_at datetime default getdate(),
updated_at datetime null
);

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

CREATE TABLE wishlist (
    wishlist_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES users(user_id),
    product_id INT FOREIGN KEY REFERENCES products(product_id),
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME NULL
);
GO