create database ShopManager;
use ShopManager;
-- 	Phần DDL
create table Categories(
	category_id int primary key auto_increment,
    category_name varchar(25) not null unique
);
create table Products(
	product_id int primary key auto_increment,
    product_name varchar(50) not null unique,
    price decimal(18,2) check(price > 0),
    stock int not null check(stock > 0),
	category_id int,
    constraint fk_products_categories
    foreign key (category_id) references Categories(category_id)
);
-- Phần DML
-- Câu 1:
select * from Categories;
select * from Products;
insert into Categories (category_name) values
('Điện tử'),
('Thời trang');
insert into Products(product_name, price, stock, category_id) values
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);
-- Câu 2:
update Products set price = 26000000 where product_name = 'iPhone 15';
update Products set stock = stock + 10 where category_id = 1;
-- Câu 3:
delete from Products where product_id = 4;
delete from Products where price < 1000000;
-- Câu 4:
select p.product_id, p.product_name, p.price, p.stock, p.category_id from Products p;
select c.category_id, c.category_name from Categories c;
select distinct p.category_id from Products p;
select p.product_id, p.product_name, p.price from Products p;
select min(p.price), max(p.price), avg(p.price), sum(p.price) from Products p;