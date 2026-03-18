show search_path;
set search_path to assignment;

-- create schema assignment
create schema assignment;

-- create customers table in the assignment schema
create table assignment.customers (
    customer_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    phone_number varchar(50),
    registration_date date,
    membership_status varchar(10)
);
-- create products table in the assignment schema
create table assignment.products (
    product_id int primary key,
    product_name varchar(100),
    category varchar(50),
    price decimal(10, 2),
    supplier varchar(100),
    stock_quantity int
);
-- create sales table in the assignment schema
create table assignment.sales (
    sale_id int primary key,
    customer_id int,
    product_id int,
    quantity_sold int,
    sale_date date,
    total_amount decimal(10, 2),
    foreign key (customer_id) references assignment.customers(customer_id),
    foreign key (product_id) references assignment.products(product_id)
);

-- create inventory table in the assignment schema
create table assignment.inventory (
    product_id int primary key,
    stock_quantity int,
    foreign key (product_id) references assignment.products(product_id)
);

-- inserting data into assignment.customers table
insert into assignment.customers 
(customer_id, first_name, last_name, email, phone_number, registration_date, membership_status) 
values
(1, 'karen', 'molina', 'gonzalezkimberly@glass.com', '(728)697-1206', '2020-08-27', 'bronze'),
(2, 'elizabeth', 'archer', 'tramirez@gmail.com', '778.104.6553', '2023-08-28', 'silver'),
(3, 'roberta', 'massey', 'davislori@gmail.com', '+1-365-606-7458x399', '2024-06-12', 'bronze'),
(4, 'jacob', 'adams', 'andrew72@hotmail.com', '246-459-1425x462', '2023-02-10', 'gold'),
(5, 'cynthia', 'lowery', 'suarezkiara@ramsey.com', '001-279-688-8177x4015', '2020-11-13', 'silver'),
(6, 'emily', 'king', 'igoodwin@howard.com', '(931)575-5422x5900', '2021-05-01', 'silver'),
(7, 'linda', 'larsen', 'pware@yahoo.com', '289-050-2028x7673', '2021-08-20', 'silver'),
(8, 'angela', 'hanson', 'zanderson@gmail.com', '+1-403-917-3585', '2023-03-17', 'bronze'),
(9, 'whitney', 'wilson', 'norma70@yahoo.com', '001-594-317-6656', '2024-01-27', 'bronze'),
(10, 'angela', 'atkins', 'burnsjorge@medina.org', '344.217.5788', '2025-02-05', 'silver'),
(11, 'gary', 'lucero', 'ssnyder@hotmail.com', '001-842-595-7853', '2024-10-08', 'silver'),
(12, 'matthew', 'romero', 'jennifer22@gmail.com', '556.328.91896', '2022-04-07', 'bronze'),
(13, 'ronald', 'thompson', 'hramos@hayes.biz', '298-487-2483', '2023-07-31', 'bronze'),
(14, 'suzanne', 'anderson', 'michaelcole@ruiz-ware.com', '+1-018-029-7257', '2023-11-02', 'bronze'),
(15, 'mary', 'kelly', 'matthewmurphy@gmail.com', '(845)934-9x286', '2021-01-20', 'bronze'),
(16, 'john', 'george', 'burnettlauren@gmail.com', '+1-708-200-4286', '2022-05-17', 'bronze'),
(17, 'james', 'rodriguez', 'brownbrian@blair-sanford.com', '8826047658', '2022-11-25', 'gold'),
(18, 'steven', 'burnett', 'zblackburn@yahoo.com', '(055)912-6726x1246', '2020-01-28', 'gold'),
(19, 'jonathan', 'white', 'millsseth@choi-kelly.org', '755-979-1934x772', '2022-02-06', 'bronze'),
(20, 'christopher', 'santiago', 'heidimaddox@hotmail.com', '118-589-6973x058', '2021-10-16', 'silver'),
(21, 'john', 'diaz', 'gsmith@hotmail.com', '369.915.4337', '2022-09-17', 'gold'),
(22, 'curtis', 'rose', 'ryanmartinez@moore.com', '(921)461-2128', '2021-12-14', 'bronze'),
(23, 'charles', 'hughes', 'jonesangela@frank-lynn.com', '(152)603-5387x8994', '2024-07-29', 'silver'),
(24, 'sarah', 'cooke', 'whitedennis@tucker.org', '(641)830-6756x56741', '2024-12-15', 'bronze'),
(25, 'luis', 'harrison', 'melvin70@gmail.com', '516.509.9493', '2021-08-19', 'silver'),
(26, 'annette', 'greene', 'aaron68@hall.com', '(733)734-1847x1078', '2025-04-12', 'bronze'),
(27, 'melissa', 'jacobson', 'becklarry@gmail.com', '562-245-7784x4729', '2023-04-28', 'bronze'),
(28, 'julie', 'gardner', 'adamsrodney@hall.com', '+1-014-029-3206x188', '2024-03-31', 'gold'),
(29, 'margaret', 'taylor', 'lfuller@hotmail.com', '(299)340-8900x297', '2021-09-06', 'bronze'),
(30, 'erika', 'mckee', 'wsmith@gmail.com', '(160)040-7321', '2021-05-25', 'silver'),
(31, 'donna', 'whitney', 'justinnicholson@gmail.com', '7086491657', '2022-08-07', 'gold'),
(32, 'kristina', 'wade', 'ashley30@richards-young.com', '603-604-2831x303', '2024-03-16', 'silver'),
(33, 'joshua', 'green', 'ihartman@yahoo.com', '988-232-8285x00933', '2024-05-14', 'silver'),
(34, 'john', 'leblanc', 'herickson@green.info', '229.016.2527x20209', '2022-12-24', 'silver'),
(35, 'nicholas', 'campbell', 'ghernandez@hotmail.com', '(982)215-6626', '2022-06-06', 'gold'),
(36, 'christopher', 'hicks', 'ryan48@gmail.com', '884.881.7758', '2021-04-03', 'silver'),
(37, 'craig', 'miller', 'scampbell@johnson.net', '390-328-7286x021', '2024-04-30', 'silver'),
(38, 'jennifer', 'bailey', 'dwright@hotmail.com', '001-992-011-9250', '2022-09-07', 'silver'),
(39, 'emma', 'davis', 'lisalester@hotmail.com', '911.706.3025', '2021-06-04', 'gold'),
(40, 'michael', 'wilson', 'lmerritt@wallace-wang.com', '462.021.3233', '2025-01-14', 'bronze'),
(41, 'sarah', 'church', 'deniseramos@gmail.com', '(840)285-3653x61868', '2021-03-14', 'silver'),
(42, 'carolyn', 'stevenson', 'george62@garrison.net', '040.179.1155', '2024-07-26', 'silver'),
(43, 'sarah', 'cole', 'amandamartin@hotmail.com', '481-651-5206x4800', '2024-07-27', 'silver'),
(44, 'jeremiah', 'lozano', 'bethany38@lopez.net', '846-327-7426', '2023-01-02', 'bronze'),
(45, 'leslie', 'boyd', 'cartermorgan@scott-franco.com', '+1-583-786-3525', '2022-10-22', 'silver'),
(46, 'carrie', 'anderson', 'stevenlivingston@yahoo.com', '+1-086-709-5530x6149', '2024-08-23', 'gold'),
(47, 'jared', 'davis', 'mooretodd@cook.com', '001-069-544-8807x2397', '2022-08-29', 'bronze'),
(48, 'james', 'soto', 'patriciaburns@yahoo.com', '129.857.8193x421', '2023-01-27', 'gold'),
(49, 'cody', 'kline', 'bradfordleslie@hotmail.com', '+1-710-706-3703x7998', '2022-06-28', 'bronze'),
(50, 'jennifer', 'perkins', 'austinowens@hill.info', '762.009.1882', '2020-10-19', 'silver');

select * from assignment.customers;

-- inserting data into assignment.products table
insert into assignment.products 
(product_id, product_name, category, price, supplier, stock_quantity) 
values
(1, 'laptop', 'electronics', 999.99, 'dell', 50),
(2, 'smartphone', 'electronics', 799.99, 'samsung', 150),
(3, 'washing machine', 'appliances', 499.99, 'lg', 30),
(4, 'headphones', 'accessories', 199.99, 'sony', 100),
(5, 'refrigerator', 'appliances', 1200.00, 'whirlpool', 40),
(6, 'smart tv', 'electronics', 1500.00, 'samsung', 20),
(7, 'microwave', 'appliances', 180.00, 'panasonic', 75),
(8, 'blender', 'appliances', 50.00, 'ninja', 200),
(9, 'gaming console', 'electronics', 350.00, 'sony', 60),
(10, 'wireless mouse', 'accessories', 25.00, 'logitech', 300),
(11, 'keyboard', 'accessories', 49.99, 'logitech', 250),
(12, 'monitor', 'electronics', 250.00, 'acer', 120),
(13, 'external hard drive', 'electronics', 80.00, 'seagate', 90),
(14, 'tablet', 'electronics', 400.00, 'apple', 70),
(15, 'smartwatch', 'electronics', 199.99, 'apple', 120);

select * from assignment.products;

-- inserting data into assignment.sales table
insert into assignment.sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
values
(1, 1, 1, 1, '2023-07-15', 999.99),
(2, 2, 2, 2, '2023-08-20', 1599.98),
(3, 3, 3, 1, '2023-09-10', 499.99),
(4, 4, 4, 3, '2023-07-25', 599.97),
(5, 5, 5, 1, '2023-06-18', 1200.00),
(6, 6, 6, 1, '2023-10-05', 1500.00),
(7, 7, 7, 1, '2023-08-01', 180.00),
(8, 8, 8, 2, '2023-09-02', 100.00),
(9, 9, 9, 1, '2023-10-10', 350.00),
(10, 10, 10, 3, '2023-11-12', 75.00),
(11, 11, 11, 2, '2023-12-01', 100.00),
(12, 12, 12, 1, '2023-12-07', 250.00),
(13, 13, 13, 1, '2024-01-15', 80.00),
(14, 14, 14, 1, '2024-02-05', 400.00),
(15, 15, 15, 1, '2024-01-05', 199.99);

-- inserting data into assignment.inventory table
insert into assignment.inventory 
(product_id, stock_quantity) 
values
(1, 50),
(2, 150),
(3, 30),
(4, 100),
(5, 40),
(6, 20),
(7, 75),
(8, 200),
(9, 60),
(10, 300),
(11, 250),
(12, 120),
(13, 90),
(14, 70),
(15, 120);

-- select all data from assignment.customers table
select * from assignment.customers;

-- select all data from assignment.products table
select * from assignment.products;

-- select all data from assignment.sales table
select * from assignment.sales;

-- select all data from assignment.inventory table
select * from assignment.inventory;

-- 1. write a query to select all data from the `customers` table.
select * from assignment.customers; 

-- 2. write a query to select the total number of products from the `products` table.
select count(*) from assignment.products;

-- 3. write a query to select the product name and its price from the `products` table where the price is greater than 500.
select product_name, price 
from assignment.products
where price>500;

-- 4. write a query to find the average price of all products from the `products` table.
select avg(price) as average_price
from assignment.products;

-- 5. write a query to find the total sales amount from the `sales` table.
select sum(total_amount)
from assignment.sales;

-- 6. write a query to select distinct membership statuses from the `customers` table.
select distinct membership_status
from assignment.customers;

-- 7. write a query to concatenate first and last names of all customers and show the result as `full_name`.
select concat (first_name, ' ', last_name) as full_name
from assignment.customers;

-- 8. write a query to find all products in the `products` table where the category is 'electronics'.
select * from assignment.products p
where p.category = 'electronics';

-- 9. write a query to find the highest price from the `products` table.
select product_name, price
from assignment.products
order by price desc
limit 1; 

select max(price) 
from assignment.products;

-- 10. write a query to count the number of sales for each product from the `sales` table.
select product_id, count(sale_id) 
from assignment.sales
group by product_id;

-- 11. write a query to find the total quantity sold for each product from the `sales` table.
select product_id, sum(quantity_sold) 
from assignment.sales
group by product_id; 

-- 12. write a query to find the lowest price of products in the `products` table.
select min(price)
from assignment.products; 

select product_name, price
from assignment.products
order by price asc
limit 1;

-- 13. write a query to find customers who have purchased products with a price greater than 1000.
select s.customer_id, c.first_name, c.last_name, p.price 
from customers c 
inner join  sales s 
on c.customer_id=s.customer_id 
inner join products p 
on s.product_id=p.product_id 
where p.price>1000;

-- 14. write a query to join the `sales` and `products` tables on product_id, and select the product name and total sales amount.
select p.product_name, sum(s.total_amount) as total_sales
from assignment.sales s
inner join assignment.products p
on s.product_id=p.product_id
group by p.product_name 
order by total_sales desc;

-- 15. write a query to join the `customers` and `sales` tables and find the total amount spent by each customer.
select c.first_name, c.last_name, sum(s.total_amount) as total_expenditure
from assignment.customers c
inner join assignment.sales s
on c.customer_id=s.customer_id
group by c.first_name, c.last_name 
order by total_expenditure desc;

-- 16. write a query to join the `customers`, `sales`, and `products` tables, and show each customer's first and last name, product name, and quantity sold.
select c.first_name, c.last_name, p.product_name, s.quantity_sold
from assignment.customers c
inner join assignment.sales s 
on c.customer_id=s.customer_id
inner join assignment.products p
on p.product_id=s.product_id; 

-- 17. write a query to perform a self-join on the `customers` table and find all pairs of customers who have the same membership status.
select 
    concat(c1.first_name, ' ', c1.last_name) as customer_a, 
    concat(c2.first_name, ' ', c2.last_name) as customer_b, 
    c1.membership_status
from 
    customers c1
inner join
    customers c2 on c1.membership_status = c2.membership_status
where 
    c1.customer_id < c2.customer_id;

-- 18. write a query to join the `sales` and `products` tables, and calculate the total number of sales for each product.
select p.product_id, p.product_name, sum(s.quantity_sold) as  total_sold
from products p
inner join sales s 
on p.product_id=s.product_id
group by p.product_id
order by p.product_id asc; 

-- 19. write a query to find the products in the `products` table where the stock quantity is less than 100.
select p.product_id, p.product_name, p.stock_quantity
from products p
where stock_quantity <100; 

-- 20. write a query to join the `sales` table and the `products` table, and find products with sales greater than 5.
select p.product_name, s.quantity_sold
from products p 
inner join sales s 
on p.product_id=s.product_id
where s.quantity_sold>5; 

-- 21. write a query to select customers who have purchased products that are either in the 'electronics' or 'appliances' category.
select c.first_name, c.last_name, p.category
from customers c 
inner join sales s 
on c.customer_id=s.customer_id
inner join products p
on s.product_id=p.product_id
where p.category='electronics' or p.category='appliances';

-- 22. write a query to calculate the total sales amount per product and group the result by product name.
select p.product_name, s.total_amount
from sales s 
inner join products p 
on s.product_id=p.product_id;

-- 23. write a query to join the `sales` table with the `customers` table and select customers who made a purchase in the year 2023.
select c.first_name, c.last_name, s.sale_date
from customers c
join sales s 
on c.customer_id=s.customer_id
where s.sale_date between '2023-01-01' and '2023-12-31';

-- 24. write a query to find the customers with the highest total sales in 2023.
select c.first_name, c.last_name, s.sale_date, s.total_amount
from customers c
inner join sales s 
on c.customer_id=s.customer_id
where s.sale_date between '2023-01-01' and '2023-12-31'
order by s.total_amount desc;

-- 25. write a query to join the `products` and `sales` tables and select the most expensive product sold.
select p.product_name, s.total_amount
from products p
join sales s 
on p.product_id=s.product_id
order by s.total_amount desc; 

-- 26. write a query to find the total number of customers who have purchased products worth more than 500.
select count(s.customer_id)
from sales s
inner join products p
on p.product_id=s.product_id
where s.total_amount>500;

-- 27. write a query to join the `products`, `sales`, and `customers` tables and find the total number of sales made by customers who are in the 'gold' membership tier.
select count(s.sale_id)
from sales s
inner join customers c 
on c.customer_id=s.customer_id
inner join products p
on s.product_id=p.product_id
where c.membership_status='gold'; 

-- 28. write a query to join the `products` and `inventory` tables and find all products that have low stock (less than 10).
select p.product_name, i.stock_quantity
from inventory i 
join products p 
on i.product_id=p.product_id
where p.stock_quantity<100;

-- *29. write a query to find customers who have purchased more than 2 products and show the total quantity of products they have bought.

select c.first_name, c.last_name, sum(s.quantity_sold) as total_quantity
from customers c 
inner join sales s 
on c.customer_id=s.customer_id
group by c.first_name, c.last_name
having sum(s.quantity_sold)>2;


-- *30. write a query to find the average quantity sold per product.

select 
    p.product_id, 
    p.product_name, 
    avg(s.quantity_sold) as avg_quantity_per_sale
from
    products p
join 
    sales s on p.product_id = s.product_id
group by
    p.product_id, p.product_name;

-- 31. write a query to find the number of sales made in the month of december 2023.
select count(sale_id)
from sales s 
where sale_date between '2023-12-01' and '2023-12-31';

-- 32. write a query to find the total amount spent by each customer in 2023 and list the customers in descending order.
select c.first_name, c.last_name, sum(s.total_amount) as total_customer_expenditure
from customers c 
inner join sales s 
on c.customer_id=s.customer_id
where sale_date between '2023-01-01' and '2023-12-31'
group by c.first_name, c.last_name
order by total_customer_expenditure desc ; 

-- 33. write a query to find all products that have been sold but have less than 5 units left in stock.
select p.product_id, p.product_name, s.quantity_sold, p.stock_quantity
from products p 
inner join sales s 
on p.product_id=s.product_id 
where p.stock_quantity<5; 

-- 34. write a query to find the total sales for each product and order the result by the highest sales.
select p.product_id, p.product_name, sum(s.quantity_sold)
from products p 
inner join sales s 
on p.product_id=s.product_id 
group by p.product_id
order by sum(s.quantity_sold) desc; 

-- 35. write a query to find all customers who bought products within 7 days of their registration date.
select s.sale_id, c.first_name, c.last_name 
from customers c 
inner join sales s 
on c.customer_id=s.customer_id 
where s.sale_date-c.registration_date<=7; 

-- 36. write a query to join the `sales` table with the `products` table and filter the results by products priced between 100 and 500.
select s.product_id, p.product_name, p.price 
from products p 
join sales s 
on p.product_id=s.product_id 
where p.price between 100 and 500; 

-- 37. write a query to find the most frequent customer who made purchases from the `sales` table.
select customer_id, count(sale_id) as purchase_count
from sales
group by customer_id
order by purchase_count desc; 

-- 38. write a query to find the total quantity of products sold per customer.
select c.customer_id, c.first_name, c.last_name, sum(s.quantity_sold) as total_quantity
from customers c 
join sales s 
on c.customer_id=s.customer_id 
group by c.customer_id 
order by total_quantity desc;

-- 39. write a query to find the products with the highest stock and lowest stock, and display them together in a single result set.

(select 
    product_name, 
    stock_quantity, 
    'highest stock' as status
from products
order by stock_quantity desc
limit 1)

union all

(select 
    product_name, 
    stock_quantity, 
    'lowest stock' as status
from products
order by stock_quantity asc
limit 1); 

-- 40. write a query to find products whose names contain the word 'phone' and their total sales.
select p.product_name, sum(s.total_amount) as total_sales
from products p 
inner join sales s 
on p.product_id=s.product_id 
where p.product_name like '%phone%'
group by p.product_name; 

-- 41. write a query to perform an `inner join` between `customers` and `sales`, then display the total sales amount and the product names for customers in the 'gold' membership status.
select p.product_name,  c.membership_status, sum(s.total_amount) as total_sales_amount
from customers c 
inner join sales s 
on c.customer_id=s.customer_id 
inner join products p 
on s.product_id=p.product_id 
where c.membership_status='gold'
group by p.product_name, c.membership_status; 

-- 42. write a query to find the total sales of products by category.
select p.category, sum(s.total_amount) as total_sales
from products p 
join sales s 
on p.product_id=s.product_id 
group by p.category
order by total_sales asc;

-- 43. write a query to join the `products` table with the `sales` table, and calculate the total sales for each product, grouped by month and year.
select 
    p.product_name,
    extract('month' from s.sale_date) as sale_month,
    extract('year' from s.sale_date) as sale_year,
    sum(s.total_amount) as total_sales
from products p
inner join sales s 
on p.product_id = s.product_id
group by p.product_name, sale_month, sale_year
order by total_sales desc;
    
-- 44. write a query to join the `sales` and `inventory` tables and find products that have been sold but still have stock remaining.
select s.product_id,sum(s.quantity_sold) as quantity_sold, i.stock_quantity 
from sales s 
join inventory i 
on s.product_id=i.product_id 
where i.stock_quantity>=1
group by s.product_id, i.stock_quantity; 

-- 45. write a query to find the top 5 customers who have made the highest purchases.
select c.customer_id, c.first_name, c.last_name, sum(s.total_amount) as total_purchase 
from customers c 
join sales s 
on c.customer_id=s.customer_id
group by c.customer_id
order by total_purchase desc 
limit 5; 

-- 46. write a query to calculate the total number of unique products sold in 2023.
select count(distinct (product_id))
from sales 
where sale_date between '2023-01-01'and '2023-12-31'; 

*-- 47. write a query to find the products that have not been sold in the last 6 months.

select product_name, category, max(sale_date) as last_sale
from sales
join products using (product_id)
group by product_name, category
having max(sale_date) < (
    select max(sale_date) from sales
) - interval '6 months'
order by product_name, category;

-- 48. write a query to select the products with a price range between $200 and $800, and find the total quantity sold for each.

select p.product_id, p.product_name, p.price, sum(quantity_sold) as total_sold 
from products p 
join sales s 
on p.product_id=s.product_id 
where p.price between 200 and 800 
group by p.product_id, p.product_name, p.price 
order by total_sold asc; 

-- 49. write a query to find the customers who spent the most money in the year 2023.
select c.first_name, c.last_name, sum(s.total_amount) as total_expenditure 
from customers c 
join  sales s 
on c.customer_id=s.customer_id 
where extract(year from s.sale_date)=2023
group by c.first_name, c.last_name
order by total_expenditure desc; 

*-- 50. write a query to select the products that have been sold more than 100 times and have a price greater than 200.

select p.product_id, p.product_name, sum(s.quantity_sold) as total_sold
from products p
join sales s on p.product_id = s.product_id
where p.price > 200
group by p.product_id, p.product_name
having sum(s.quantity_sold) > 100; 



-- =====================================================
-- part 2
-- =====================================================
-- =====================================================
-- subquery questions
-- =====================================================

-- 51. which customers have spent more than the average spending of all customers?

select c.customer_id, c.first_name, c.last_name, s.total_amount
from customers c 
inner join sales s 
on c.customer_id=s.customer_id
where s.total_amount >(select avg(total_amount) from sales as avg_expenditure);

-- 52. which products are priced higher than the average price of all products?
select product_name, price 
from products 
where price>(select avg(price) from products as avg_price)
order by price desc; 

-- 53. which customers have never made a purchase?
select c.customer_id, c.first_name, c.last_name
from customers c
where not exists (select * from sales s 
    where s.customer_id = c.customer_id);

-- 54. which products have never been sold?
select p.product_id, p.product_name 
from products p 
where not exists (select * from sales s 
where p.product_id=s.sale_id); 

select product_id, product_name
from products
where product_id not in (select product_id from sales); 

-- 55. which customer made the single most expensive purchase?
select c.first_name, c.last_name, s.total_amount
from customers c 
inner join sales s 
on c.customer_id=s.customer_id
where s.total_amount=(select max(total_amount) from sales where c.customer_id=s.customer_id); 

-- 56. which products have total sales greater than the average total sales across all products?
select p.product_id, p.product_name, sum(s.total_amount) as total_sales
from products p 
join sales s  
on p.product_id=s.product_id 
where s.total_amount >(select avg(total_amount) from sales)
group by p.product_id, p.product_name
order by total_sales desc; 

-- 57. which customers registered earlier than the average registration date?
select c.first_name, c.last_name, c.registration_date 
from customers c 
where c.registration_date< (select to_timestamp (avg(extract(epoch from registration_date))) 
    from customers); 

**-- 58. which products have a price higher than the average price within their own category?
select p.category, sum(p.price)
from products p 
where 
group by p.category; 

select 
    p1.product_name, 
    p1.product_id,
    p1.category,
    p1.price
from products p1
where p1.price > (
    select avg(p2.price) 
    from products p2 
    where p2.product_id = p1.product_id
);
-- 59. which customers have spent more than the customer with id = 10?
select c.first_name, c.last_name, s.total_amount 
from customers c  
join sales s 
on c.customer_id=s.customer_id 
where s.total_amount>(select total_amount from sales where customer_id=10)
order by s.total_amount desc;

-- 60. which products have total quantity sold greater than the overall average quantity sold? 
select p.product_id, p.product_name, s.quantity_sold
from products p  
join sales s  
on p.product_id=s.product_id 
where s.quantity_sold>(select avg(quantity_sold) from sales);

set search_path to assignment;
show search_path;

select * from assignment.customers;
select * from assignment.products;
select * from assignment.sales;
select * from assignment.inventory; 
-- =====================================================
-- common table expressions (ctes)
-- =====================================================

-- 61. create an intermediate result that calculates the total amount spent by each customer,
--     then determine which customers are the top 5 highest spenders.
with customer_spending as (
    select customer_id, sum(total_amount) as total_spent
    from sales 
    group by customer_id)
select customer_id, total_spent
from customer_spending
order by total_spent desc
limit 5;

-- 62. create an intermediate result that calculates total quantity sold per product,
--     then determine which products are the top 3 most sold.

with products_sold as (select product_id, sum(quantity_sold) as total_sold 
from sales
group by product_id)
select product_id, total_sold
from products_sold
order by total_sold desc
limit 3;

-- 63. create an intermediate result showing total sales per product category,
--     then determine which category generates the highest revenue.
with category_revenue as (select p.category, sum(s.total_amount) as total_revenue
    from sales s
    join products p 
    on s.product_id = p.product_id
    group by p.category)
select 
    category, 
    total_revenue
from category_revenue
order by total_revenue desc
limit 1;

-- 64. create an intermediate result that calculates the number of purchases per customer,
--     then identify customers who purchased more than twice.
with customer_purchases as (select customer_id, count(product_id) as purchases
from sales
group by customer_id)
select customer_id, purchases
from customer_purchases 
where purchases>2
order by purchases;

-- 65. create an intermediate result that calculates the total quantity sold per product,
--     then determine which products sold more than the average quantity sold.
with product_totals as (select product_id, sum(quantity_sold) as total_quantity
    from sales
    group by product_id)
select 
    product_id, 
    total_quantity
from product_totals
where total_quantity > (select avg(total_quantity) from product_totals)
order by total_quantity desc;

-- 66. create an intermediate result that calculates total spending per customer,
--     then determine which customers spent more than the average spending.
with customer_expenditure as (select customer_id, sum(total_amount) as total_spend
    from sales
    group by customer_id)
select 
    customer_id, 
    total_spend
from customer_expenditure
where total_spend > (select avg(total_spend) from customer_expenditure)
order by total_spend desc;

-- 67. create an intermediate result that calculates total revenue per product,
--     then list the products ordered from highest revenue to lowest.
with product_revunue as (select product_id, sum(total_amount) as total_revenue
    from sales
    group by product_id)
select 
    product_id, 
    total_revenue
from product_revunue
order by total_revenue desc;

-- 68. create an intermediate result showing monthly sales totals,
--     then determine which month had the highest revenue.
with monthly_sales as (select 
extract('month' from sale_date) as sale_month, 
sum(total_amount) as sales_total
from sales
group by sale_month)
select 
sale_month,
sales_total
from monthly_sales
order by sales_total desc;

-- 69. create an intermediate result that calculates the number of sales per product,
--     then determine which products were purchased by more than three customers.
with product_sales as (select product_id, count(distinct customer_id) as total_customers 
from sales
group by product_id)
select 
product_id,
total_customers
from product_sales
where total_customers>3
order by total_customers;

-- 70. create an intermediate result showing total quantity sold per product,
--     then identify products that sold less than the average quantity sold. 
with product_totals as (select product_id, sum(quantity_sold) as total_quantity
    from sales
    group by product_id)
select 
    product_id, 
    total_quantity
from product_totals
where total_quantity < (select avg(total_quantity) from product_totals)
order by total_quantity desc;

-- =====================================================
-- window function questions
-- =====================================================

-- 71. rank customers based on the total amount they have spent.
select 
    customer_id, 
    sum(total_amount) as total_spent,
    rank() over (order by sum(total_amount) desc) as customer_rank
from sales
group by customer_id;

-- 72. rank products based on total quantity sold.
select 
    product_id, 
    sum(quantity_sold) as total_sales,
    rank() over (order by sum(quantity_sold) desc) as product_rank
from sales
group by product_id;

-- 73. identify the 3rd highest spending customer.
select 
    customer_id, total_spent
   from (select customer_id, sum(total_amount) as total_spent,
    rank() over (order by sum(total_amount) desc) as customer_rank
from sales
group by customer_id)
where customer_rank = 3;

-- 74. identify the 2nd most expensive product.
select product_name, price, price_rank from (select product_name, price, rank () over (order by price desc) as price_rank
from products 
group by product_name, price)
where price_rank=2;

-- 75. show the ranking of products within each category based on price.
select category, product_name, price, category_rank
from (select category,product_name, price, rank() over (partition by category order by price desc) as category_rank
from products) as ranked_products
where category_rank <= 3;

-- 76. show the ranking of customers based on the number of purchases they made.
select 
    customer_id,
    first_name,
    last_name,
    purchase_count,
    rank() over (order by purchase_count desc) as loyalty_rank
from (
    select 
        c.customer_id, 
        c.first_name,
        c.last_name,
        count(s.sale_id) as purchase_count
    from customers c
    join sales s on c.customer_id = s.customer_id
    group by c.customer_id, c.first_name, c.last_name
) as customer_totals;

-- 77. show the running total of sales amounts ordered by sale_date.
select 
    sale_date,
    total_amount,
    sum(total_amount) over (order by sale_date asc) as running_total
from sales;

-- 78. show the previous sale amount for each sale ordered by sale_date.
select 
    sale_date,
    total_amount,
    lag(total_amount) over (order by sale_date asc) as previous_sale_amount
from sales;

-- 79. show the next sale amount for each sale ordered by sale_date.
select
    sale_date,
    total_amount,
    lead(total_amount) over (order by sale_date asc) as next_sale_amount
from sales;

-- 80. divide customers into 4 groups based on total spending.
select 
    customer_id,
    first_name,
    total_spent,
    ntile(4) over (order by total_spent desc) as spending_quartile
from (
    select 
        c.customer_id, 
        c.first_name, 
        sum(s.total_amount) as total_spent
    from customers c
    join sales s on c.customer_id = s.customer_id
    group by c.customer_id, c.first_name
) as customer_spending;

set search_path to assignment;
show search_path;
select * from customers;
select * from products;
select * from sales;
-- =====================================================
-- advanced analytical questions
-- =====================================================

-- 81. which customers bought products in more than one category?
with unique_categories as (
    select distinct 
        s.customer_id, 
        p.category
    from sales s
    join products p on s.product_id = p.product_id
),
category_counts as (
    select 
        customer_id,
        category,
        count(*) over(partition by customer_id) as category_count
    from unique_categories
)
select distinct customer_id
from category_counts
where category_count = 1;


with cust_cat as (
	select c.customer_id, c.first_name, c.last_name, count(distinct p.category) as no_of_categories
	from customers c
	join sales s
		on c.customer_id = s.customer_id
	join products p
		on s.product_id = p.product_id
	group by c.customer_id, c.first_name, c.last_name
)
select first_name, last_name, no_of_categories 
from cust_cat
where no_of_categories > 1;

-- 82. which customers purchased products within 7 days of registering?
    select 
        c.customer_id, c.first_name, c.last_name, 
       (s.sale_date - c.registration_date) as date_diff
    from customers c
    join sales s on c.customer_id = s.customer_id
    where s.sale_date - c.registration_date  between 0 and 7;

  select 
        c.customer_id, c.first_name, c.last_name, 
       (s.sale_date - c.registration_date) as date_diff
    from customers c
    join sales s on c.customer_id = s.customer_id
    where s.sale_date - c.registration_date <=7
  	and s.sale_date - c.registration_date>0;
  
-- 83. which products have lower stock remaining than the average stock quantity?
select product_name, stock_quantity 
from products
where stock_quantity < (select avg(stock_quantity) from products)
order by stock_quantity desc;

-- 84. which customers purchased the same product more than once?
with product_sale as (
	select c.customer_id, c.first_name, c.last_name, p.product_name, count(s.product_id) as no_of_product
	from customers c
	join sales s
		on c.customer_id = s.customer_id
	join products p
		on s.product_id = p.product_id
	group by c.customer_id, c.first_name, c.last_name, p.product_name
)
select first_name, last_name, product_name, no_of_product
from product_sale 
where no_of_product > 1;

-- 85. which product categories generated the highest total revenue?
select p.category, sum(s.total_amount) as total_revenue
from products p
join sales s
on p.product_id = s.product_id
group by p.category
order by total_revenue desc;

-- 86. which products are among the top 3 most sold products?
with sold_prod as (
	select p.product_id, p.product_name, sum(s.quantity_sold) as total_qty_sold
	from products p
	join sales s
	on p.product_id = s.product_id
	group by p.product_id, p.product_name
)
select product_name, total_qty_sold
from (select *, dense_rank() over(order by total_qty_sold desc) as rank_qty_sold from sold_prod)
where rank_qty_sold <= 3;

-- 87. which customers purchased the most expensive product?

select full_name, product_name, price, rank_price
from (select c.customer_id, concat(c.first_name, ' ', c.last_name) as full_name, p.product_name, p.price,
rank() over(order by p.price desc) as rank_price
from customers c
join sales s
	on c.customer_id = s.customer_id
join products p
	on s.product_id = p.product_id)
where rank_price = 1;

-- 88. which products were purchased by the highest number of unique customers?
select product_name, unique_customers
from (select p.product_id, p.product_name, count(distinct s.customer_id) as unique_customers,
rank() over(order by count(distinct s.customer_id) desc) as rank_cust
from sales s
join products p
on s.product_id = p.product_id
group by p.product_id, p.product_name)
where rank_cust = 1;

-- 89. which customers made purchases above the average sale amount?
select c.customer_id, concat(c.first_name, ' ', c.last_name) as full_name, sum(s.total_amount) as total_sales
from customers c
join sales s
on c.customer_id = s.customer_id
group by c.customer_id, full_name
having sum(s.total_amount) > (select avg(total_amount) from sales)
order by total_sales desc;
-- 90. which customers purchased more products than the average quantity purchased per customer?
select c.customer_id, concat(c.first_name, ' ', c.last_name) as full_name, sum(s.quantity_sold) as total_qnty_sales
from customers c
join sales s
on c.customer_id = s.customer_id
group by c.customer_id, full_name
having sum(s.quantity_sold) > (select avg(quantity_sold) from sales)
order by total_qnty_sales desc;

-- =====================================================
-- advanced window + analytical problems
-- =====================================================

-- 91. which customers rank in the top 10% of spending?
with customer_rank as (
    select 
        s.customer_id, c.first_name, c.last_name, 
        sum(total_amount) as total_spent,
        ntile(10) over (order by sum(total_amount) desc) as decile
    from sales s
    join customers c
    on s.customer_id=c.customer_id
    group by s.customer_id, c.first_name, c.last_name
)
select customer_id, first_name, last_name, total_spent
from customer_rank
where decile = 1;

select first_name, last_name, total_spend, quartile_rank
from (select c.customer_id, c.first_name, c.last_name, sum(s.total_amount) as total_spend, ntile(10)
over(order by sum(s.total_amount) desc) as quartile_rank
from customers c
join sales s
on c.customer_id = s.customer_id
group by c.customer_id, c.first_name, c.last_name)
where quartile_rank = 1;

-- 92. which products contribute to the top 50% of total revenue?
with product_rev as (
    select 
        s.product_id, p.product_name, 
        sum(s.total_amount) as total_spent,
        ntile(2) over (order by sum(s.total_amount) desc) as decile
    from sales s
    join products p
    on s.product_id=p.product_id
    group by s.product_id, p.product_name
)
select product_id, product_name, total_spent
from product_rev
where decile = 1;

-- 93. which customers made purchases in consecutive months?
with total_purchases as (
	select c.customer_id, c.first_name, c.last_name, extract(month from s.sale_date) as mnth, sum(s.total_amount) as purchases
	from customers c
	join sales s 
	on c.customer_id = s.customer_id
	group by c.customer_id, c.first_name, c.last_name, mnth
)
select first_name, last_name, purchases, mnth, next_mnth 
from (select *, lead(mnth) over(partition by customer_id order by mnth asc) as next_mnth from total_purchases)
where next_mnth - mnth = 1;
-- 94. which products experienced the largest difference between stock quantity and total quantity sold?
select product_name, stock_rem
from (select p.product_id, p.product_name, sum(p.stock_quantity - s.quantity_sold) as stock_rem,
rank() over(order by sum(p.stock_quantity - s.quantity_sold) desc) as rank_rem
from products p
join sales s
on p.product_id = s.product_id
group by p.product_id, p.product_name)
where rank_rem = 1;

-- 95. which customers have spending above the average spending of their membership tier?
with total_spend_customer as(
	select c.customer_id, c.first_name, c.last_name, c.membership_status, sum(s.total_amount) as total_spending
	from customers c
	join sales s
	on c.customer_id = s.customer_id
	group by c.customer_id, c.first_name, c.last_name, c.membership_status
),
average_spend_status as(
	select customer_id, first_name, last_name, membership_status, total_spending, 
	avg(total_spending) over(partition by membership_status) as average_spending
	from total_spend_customer
)
select customer_id, first_name, last_name, membership_status, total_spending
from average_spend_status
where total_spending > average_spending;

-- 96. which products have higher sales than the average sales within their category?
with total_sales_product as(
	select p.product_id, p.product_name, p.category, sum(s.total_amount) as total_sales
	from products p
	join sales s
	on p.product_id = s.product_id
	group by p.product_id, p.product_name, p.category
),
average_sale_category as(
	select product_id, product_name, category, total_sales, 
	avg(total_sales) over(partition by category) as average_sale
	from total_sales_product
)
select product_id, product_name, category, total_sales
from average_sale_category
where total_sales > average_sale;

-- 97. which customer made the largest single purchase relative to their total spending?
with purchase_ratios as (
    select 
        customer_id,
        sale_id,
        total_amount as purchase_amount,
        sum(total_amount) over(partition by customer_id) as total_customer_spend,
        (total_amount / sum(total_amount) over(partition by customer_id)) * 100 as percent_of_total
    from sales
)
select 
    customer_id,
    sale_id,
    purchase_amount,
    total_customer_spend,
    round(percent_of_total, 2) as ratio_percent
from purchase_ratios
order by ratio_percent desc;


with customer_totals as (
    select customer_id, sum(total_amount) as total_spent
    from sales
    group by customer_id
)
select *
from (select c.customer_id, concat(c.first_name,' ',c.last_name) as full_name, s.total_amount,
    (s.total_amount / ct.total_spent) as ratio,
    rank() over(order by s.total_amount::numeric / ct.total_spent desc) as rnk
    from sales s
    join customer_totals ct
        on s.customer_id = ct.customer_id
    join customers c
        on c.customer_id = s.customer_id
) t
where rnk = 1;

-- 98. which products rank among the top 3 most sold products within each category?
select category, product_name, total_quantity, category_rank
from (
    select 
        p.category,
        p.product_name, 
        sum(s.quantity_sold) as total_quantity,
        dense_rank() over (
            partition by p.category 
            order by sum(s.quantity_sold) desc
        ) as category_rank
    from products p
    join sales s on p.product_id = s.product_id
    group by p.category, p.product_name
) as ranked_products
where category_rank <= 3;

-- 99. which customers are tied for the highest total spending?
with ranked_spending as (
    select 
        customer_id, 
        sum(total_amount) as total_spent,
        dense_rank() over (order by sum(total_amount) desc) as spending_rank
    from sales
    group by customer_id
)
select 
    customer_id, 
    total_spent
from ranked_spending
where spending_rank = 1;

-- 100. which products generated sales every year present in the dataset?
select p.product_name
from products p
join sales s
    on p.product_id = s.product_id
group by p.product_id, p.product_name
having count(distinct extract(year from s.sale_date)) =
       (select count(distinct extract(year from sale_date)) from sales);