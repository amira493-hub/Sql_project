
-- CREATE DATABASE

create database store
on 
primary
(
name = school_date,
filename = 'D:\Desktop\MSSQL17.MSSQLSERVER02\MSSQL\DATA\school_data.mdf', 
size = 50mb,
maxsize = 500mb,
filegrowth = 10mb
)
log on
(
name = school_log,
filename = 'D:\Desktop\MSSQL17.MSSQLSERVER02\MSSQL\DATA\school_log.ldf', 
size = 20mb,
maxsize = 200mb,
filegrowth = 5mb
)

--CREATE SCHEMAS

use store;
go
create schema sales;
--go
--create schema production;

--CREATE TABLES

create table customer (
	customer_id int identity(1,1) primary key,
	first_name varchar(20) not null,
	last_name varchar(20) not null,
	phone char(11) not null unique check (len(phone) = 11),
	email varchar(20) not null unique,
	street varchar(30) not null,
	city varchar(20) not null,
	state varchar(20) not null,
	zip_code char(5) not null check(len(zip_code) = 5)
);

--insert into customer
--values('Amira', 'Ahmed', '01006002981', 'a@ara', '12 hassan', 'cairo', 'cairo', '13945', '66')

--alter table customer
--ADD CONSTRAINT DF_Customer_Age DEFAULT 0 FOR age;

--use store
--alter table customer
--drop column first_name
--add  first_name varchar(20)
--add constraint first_name 
--unique(first_name);


create table orders (
	order_id int primary key ,
	customer_id int ,
	order_status varchar(10) not null , 
	order_date timestamp not null ,
	required_date date not null  ,
	shipped_date date ,
	store_id int,
	staff_id int ,
	foreign key (customer_id) references customer(customer_id),
)

alter table orders 
add constraint FK_orders_stores
foreign key (store_id) references stores(store_id)

alter table orders 
add constraint FK_orders_staffs
foreign key (staff_id) references staffs(staff_id)

create table staffs(
	staff_id int primary key,
	first_name varchar(20) not null ,
	last_name varchar(20) not null,
	email varchar(20)not null unique,
	phone char(11) not null unique check (len(phone) = 11) ,
	active char(3) check (active in ('yes', 'no')) default 'yes',
	store_id int,
	manager_id int,
	foreign key (store_id) references stores(store_id),
)

create table stores(
	store_id int primary key ,
	store_name varchar(20) not null unique, 
	phone char(11) not null unique check (len(phone) = 11),
	email varchar(20) not null unique,
	street varchar(30) not null,
	city varchar(20) not null ,
	state  varchar(20) not null,
	zip_code char(5) not null check(len(zip_code) = 5)
)

create table order_items(
	order_id int,
	item_id int primary key,
	product_id int,
	quantity int not null,
	list_price decimal not null,
	discount int not null,
	foreign key (order_id) references orders(order_id),
	foreign key (product_id) references products(product_id)
)

create table categories(
	category_id int primary key ,
	category_name varchar(20) not null 
)

create table products(
	product_id int primary key ,
	product_name varchar(20) not null unique ,
	brand_id int ,
	category_id int ,
	model_year char(4) not null check( len( model_year) = 4),
	list_price decimal not null, 
	foreign key (brand_id) references brands(brand_id)
)

create table stocks(
	store_id int ,
	product_id int ,
	quantity int not null,
	foreign key (product_id) references products(product_id),
	foreign key (store_id) references stores(store_id)
)

create table brands(
	brand_id int primary key  ,
	brand_name varchar(20) not null unique 
)

