create database ShopManager;

use ShopManager;



create table categories (
    cate_id int primary key auto_increment,
    cate_name varchar(100) not null
);

create table product (
    pro_id int primary key auto_increment,
    pro_name varchar(100) not null unique,
    price varchar(100) not null check (price > 0),
    stock varchar(100) not null ,
    cate_id int,
    foreign key (cate_id) references categories (cate_id)
);

insert into categories (cate_name)
values ('dien tu'),
       ('thoi trang');
       
       
insert into product (pro_name, price, stock, cate_id)
values ( 'ip15', 25000000, 10,1),
       ('ss s23', 2000000, 5,2),
       ('áo thun nam', 500000, 50,2),
       ('giày thể thao', 12000000, 20,2);

update product 
set price = '26000000'
where pro_id = 1; 

update product 
set stock = stock + 10
where cate_id = 1 ;

delete from product
where pro_id = 4; 

delete from product 
where price < 1000000;

select pro_name from product;

select * from product where stock > 15;

select * from product where price >= 1000000 and price <= 25000000 ;

select * from product where cate_id <> 1 and price > 500000;








       
       
