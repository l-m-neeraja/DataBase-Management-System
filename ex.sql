create table customers(
    id INT primary key,
    name varchar(50),
    order_id int
);
create table orders(
    id INT primary key,
    ordered_date DATE
);
insert into customers values(1,'Alice',1);
insert into customers values(2,'Bob',2);
insert into customers values(3,'Charlie',1);

insert into orders values(1,to_date('20-01-2024','DD-MM-YYYY'));
insert into orders values(2,to_date('20-02-2024','DD-MM-YYYY'));

select c.id,c.name, c.order_id, o.ordered_date  from customers c join orders o on c.order_id = o.id;