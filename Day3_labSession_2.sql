create database test1;
use test1;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30),
    status VARCHAR(20)
);
 
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount INT
);
 
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    customer_id INT,
    payment_date DATE,
    amount INT
);
 
 
INSERT INTO customers VALUES
(1, 'Amit', 'Delhi', 'Active'),
(2, 'Bala', 'Chennai', 'Active'),
(3, 'Charan', 'Mumbai', 'Inactive'),
(4, 'Deepa', 'Delhi', 'Active'),
(5, 'Esha', 'Mumbai', 'Active');
 
INSERT INTO orders VALUES
(101, 1, '2024-01-05', 5000),
(102, 1, '2024-02-10', 7000),
(103, 2, '2024-01-15', 3000),
(104, 2, '2024-03-20', 8000),
(105, 4, '2024-02-25', 6000);
 
INSERT INTO payments VALUES
(201, 1, '2024-01-07', 5000),
(202, 1, '2024-02-12', 4000),
(203, 2, '2024-01-17', 3000),
(204, 4, '2024-03-01', 6000);

-- Question 1

select c.customer_name
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having count(o.order_id) >
(
    select avg(order_count)
    from (
        select count(order_id) as order_count
        from orders
        group by customer_id
    ) t
);

-- Question 2

select c.customer_name
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having sum(o.order_amount) >
(
    select avg(order_amount)
    from orders
);

-- Question 3

select customer_name
from customers
where city in (
    select city
    from customers
    where status = 'Inactive'
);

-- Question4

select c.customer_name
from customers c
left join payments p on c.customer_id = p.customer_id
where p.payment_id is null;

-- Question5

select c.customer_name
from customers c
join orders o on c.customer_id = o.customer_id
left join payments p on c.customer_id = p.customer_id
group by c.customer_id, c.customer_name
having coalesce(sum(p.amount), 0) < sum(o.order_amount);

-- Question 6

select c.customer_name
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having count(o.order_id) = 1;

-- Question 7

select c.customer_name
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having count(o.order_id) = 1;

-- Question 8

select distinct c.customer_name
from customers c
join orders o on c.customer_id = o.customer_id
where o.order_amount >
any (
    select o2.order_amount
    from customers c2
    join orders o2 on c2.customer_id = o2.customer_id
    where c2.city = c.city
    and c2.customer_id <> c.customer_id
);

-- Question 9

select c.customer_name
from customers c
left join orders o on c.customer_id = o.customer_id
join payments p on c.customer_id = p.customer_id
where o.order_id is null;





