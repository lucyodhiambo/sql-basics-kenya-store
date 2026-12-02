create schema kenya_store;

set search_path to kenya_store;

create table customers(
	customer_id INTEGER PRIMARY KEY,
full_name VARCHAR(100),
gender VARCHAR(10),
county VARCHAR(50),
signup_date DATE
);

CREATE TABLE orders (
order_id INTEGER PRIMARY KEY,
customer_id INTEGER REFERENCES customers(customer_id),
order_date DATE,
product VARCHAR(100),
category VARCHAR(50),
amount NUMERIC(12,2),
payment_method VARCHAR(30),
status VARCHAR(20)
);

select * from customers;
select * from orders;

--Q1 Select the full_name and county of all customers.
select full_name, county
from customers c;

--Q2. List all customers from Nairobi.

select full_name, gender,county
from customers c
where county ='Nairobi';

--Q3. Show all orders with an amount greater than 5000, highest first.
select *
from orders o
where amount > 5000
order by amount desc;

--Q4. Show the 5 largest orders (order_id, product, amount).
select order_id,product,amount
from orders o 
order by amount desc 
limit 5;

--Q5. List all orders with status Completed paid by M-Pesa.
select *
from orders o 
where status = 'Completed'
	and payment_method = 'M-Pesa';

--Q6. How many distinct counties do the customers come from?
select count(distinct county) as counties
from customers c;

--Q7. How many orders are in the orders table in total?

select count(order_id) as total_orders
from orders;

--Q8. What is the total revenue (sum of amount )?
select sum(amount) as total_revenue
from orders o;

--Q9. What is the average order amount? Round to 2 decimals.
select round(avg(amount),2) as avg_order_amount
from orders o;

--Q10. Count the number of orders for each payment method.

select count(order_id) as number_of_orders,payment_method
from orders o 
group by payment_method;

--Q11. Count the number of customers in each county, most first.
select county,count(customer_id) as no_of_customers
from customers c 
group by county
order by no_of_customers desc;

--corrected
--Q12. What is the total amount of orders for each status?
select sum(amount) as total_amount_orders, status
from orders o 
group by status;

--Q13. Which counties have more than 10 customers? (use HAVING )

select county, count(*) as customer_count
from customers c 
group by c.county 
having count (*)>10
order by customer_count desc;


--corrected the join
--Q14. Show each order's order_id , product , amount , and the customer's full_name and county .

select order_id, product,amount, full_name, county
from orders o
inner join customers c on o.customer_id=c.customer_id;


--corrected the group by
--Q15. What is the total amount spent by each customer? Show the customer's name and their total, highest spender
--first.

select full_name,sum(amount)as highest_spender
from customers c 
right join orders o on c.customer_id=o.customer_id 
group by c.customer_id,c.full_name
order by highest_spender desc;
