
-- drop database miniproject;

create database miniproject;
use miniproject;


create table Customer (
	customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(100) unique not null,
    sex tinyint not null,
    date_birth date 
);

create table Category (
	category_id int primary key auto_increment,
    category_name varchar(100) not null 
);

create table Product (
	product_id int primary key auto_increment,
    product_name varchar(100) not null ,
    price decimal(10,2) check(price > 0) NOT NULL ,
    category_id int not null ,
    foreign key (category_id) references category(category_id)
);
create table Orders (
	order_id int primary key auto_increment,
    order_date date default(current_date()),
    customer_id int not null,
    foreign key (customer_id) references Customer(customer_id)
);

create table Order_Detail (
	order_detail_id int primary key,
	order_id int ,
    product_id int ,
    quantity int not null ,
    total_price decimal(10,2) check(total_price > 0) NOT NULL, 
    foreign key (order_id) references Orders(order_id),
    foreign key (product_id) references Product (product_id),
    unique(order_id,product_id)
);

INSERT INTO Customer (full_name, email, sex, date_birth) VALUES
('Nguyen Van A', 'a@gmail.com', 1, '2000-01-15'),
('Tran Thi B', 'b@gmail.com', 0, '1999-05-20'),
('Le Van C', 'c@gmail.com', 1, '2001-07-10'),
('Pham Thi D', 'd@gmail.com', 0, '1998-12-01'),
('Hoang Van E', 'e@gmail.com', 1, '2002-03-25');



INSERT INTO Category (category_name) VALUES
('Electronics'),
('Clothing'),
('Food'),
('Books'),
('Furniture');


INSERT INTO Product (product_name, price, category_id) VALUES
('Laptop', 15000000, 1),
('T-Shirt', 200000, 2),
('Pizza', 150000, 3),
('Novel Book', 120000, 4),
('Chair', 500000, 5),
('Tele' , 500000, 2),
('asw' , 600000, 2);

INSERT INTO Orders (order_date, customer_id) VALUES
('2026-04-01', 1),
('2026-04-05', 2),
('2026-04-10', 3),
('2026-04-15', 4),
('2026-04-20', 5);


INSERT INTO Order_Detail (order_detail_id, order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 1, 15000000),
(2, 2, 2, 2, 400000),
(3, 3, 3, 3, 450000),
(4, 4, 4, 1, 120000),
(5, 5, 5, 2, 1000000);

set sql_safe_updates = 0;

update Product 
set price = price + 50000;

update Customer
set email = 'Hai1047@gmail.com'
where full_name = 'Nguyen Van A';


delete from Order_Detail
where order_id = 4;


-- cau 1
select full_name , email ,
		case 
			when sex = 1 then 'Nam'
            when sex = 0 then 'Nữ'
            else '3d'
		end as gender
from Customer;


-- cau 2
select full_name , email , sex , (year(now()) - year(date_birth)) as age
from Customer
order by (year(now()) -  year(date_birth)) desc
limit 3;


-- cau 3
select o.order_date , c.customer_id , c.full_name
from Orders o
inner join Customer c
on o.customer_id = c.customer_id;



-- cau 4
SELECT 
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM Category c
JOIN Product p 
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(p.product_id) >= 2;

-- cau 5
select product_name , product_id , price 
from Product p
where price > ( select avg(price) from Product);

-- câu 6
SELECT 
    full_name,
    email,
    sex,
    date_birth
FROM Customer
WHERE customer_id NOT IN (
    SELECT customer_id 
    FROM Orders
);


-- câu 8
SELECT 
    p.product_id,
    p.product_name,
    p.price,
    p.category_id
FROM Product p
WHERE p.price = (
    SELECT MAX(p2.price)
    FROM Product p2
    WHERE p2.category_id = p.category_id
);



