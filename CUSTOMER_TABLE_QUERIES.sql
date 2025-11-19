
--CREATING CUSTOMER TABLE
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR2(50),
    city VARCHAR2(50)
);

--INSERTING DATA(ROWS) IN CUSTOMER TABLE
INSERT INTO customer (customer_id, customer_name, city) VALUES (1, 'Ravi Kumar', 'Hyderabad');
INSERT INTO customer (customer_id, customer_name, city) VALUES (2, 'Anjali Sharma', 'Mumbai');
INSERT INTO customer (customer_id, customer_name, city) VALUES (3, 'Amit Singh', 'Delhi');
INSERT INTO customer (customer_id, customer_name, city) VALUES (4, 'Priya Verma', 'Bangalore');
INSERT INTO customer (customer_id, customer_name, city) VALUES (5, 'Rahul Jain', 'Chennai');

--CREATING ORDERS
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount NUMBER(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

--INSERTING ROWS IN ORDERS TABLE
INSERT INTO orders VALUES (101, 1, TO_DATE('2025-01-01','YYYY-MM-DD'), 1500.50);
INSERT INTO orders VALUES (102, 1, TO_DATE('2025-01-05','YYYY-MM-DD'), 2000.00);
INSERT INTO orders VALUES (103, 1, TO_DATE('2025-01-10','YYYY-MM-DD'), 3500.00);
INSERT INTO orders VALUES (104, 2, TO_DATE('2025-01-07','YYYY-MM-DD'), 800.00);
INSERT INTO orders VALUES (105, 2, TO_DATE('2025-01-12','YYYY-MM-DD'), 1900.75);
INSERT INTO orders VALUES (106, 2, TO_DATE('2025-01-15','YYYY-MM-DD'), 2600.00);
INSERT INTO orders VALUES (107, 3, TO_DATE('2025-01-08','YYYY-MM-DD'), 4200.00);
INSERT INTO orders VALUES (108, 3, TO_DATE('2025-01-18','YYYY-MM-DD'), 5800.00);
INSERT INTO orders VALUES (109, 3, TO_DATE('2025-01-22','YYYY-MM-DD'), 1200.50);
INSERT INTO orders VALUES (110, 4, TO_DATE('2025-01-02','YYYY-MM-DD'), 300.00);
INSERT INTO orders VALUES (111, 4, TO_DATE('2025-01-05','YYYY-MM-DD'), 750.25);
INSERT INTO orders VALUES (112, 4, TO_DATE('2025-01-09','YYYY-MM-DD'), 900.00);
INSERT INTO orders VALUES (113, 4, TO_DATE('2025-01-11','YYYY-MM-DD'), 1340.75);
INSERT INTO orders VALUES (114, 5, TO_DATE('2025-01-03','YYYY-MM-DD'), 2500.00);
INSERT INTO orders VALUES (115, 5, TO_DATE('2025-01-06','YYYY-MM-DD'), 4000.00);
INSERT INTO orders VALUES (116, 5, TO_DATE('2025-01-14','YYYY-MM-DD'), 1200.50);
INSERT INTO orders VALUES (117, 5, TO_DATE('2025-01-17','YYYY-MM-DD'), 1800.00);
INSERT INTO orders VALUES (118, 2, TO_DATE('2025-01-20','YYYY-MM-DD'), 3900.75);
INSERT INTO orders VALUES (119, 3, TO_DATE('2025-01-25','YYYY-MM-DD'), 2800.00);
INSERT INTO orders VALUES (120, 1, TO_DATE('2025-01-30','YYYY-MM-DD'), 5000.00);

commit;

--APPLYING AGGRIGATE FUNCTIONS (COUNT,SUM,AVG,MAX,MIN)
SELECT
--COUNT
COUNT(*) AS total_orders,
--SUM
SUM(order_amount) AS total_revenue,
--AVERAGE
AVG(order_amount) AS average_order_value,
--MAXMUM
MAX(order_amount) AS max_order_value,
--MINIMUM
MIN(order_amount) AS min_order_value
FROM orders;
    
--USING GROUP BY FUNCTION    
SELECT
customer_id,
COUNT(order_id) AS total_orders,
SUM(order_amount) AS total_revenue,
AVG(order_amount) AS avg_order_value
FROM orders
GROUP BY customer_id;
    
--FILTER GROUPING USING HAVING 
SELECT customer_id,
COUNT(order_id) AS total_orders,
SUM(order_amount) AS total_revenue
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 3;
    
    
--FILTER BY REVENUE SALES <........
SELECT customer_id,
SUM(order_amount) AS total_revenue,
COUNT(order_id) AS no_of_orders
FROM orders
GROUP BY customer_id
HAVING SUM(order_amount) > 10000;

--ROWNUM()
SELECT order_id, customer_id,order_amount,
ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date) AS order_sequence
FROM orders;
    
--RANK()
SELECT order_id,customer_id,order_amount,
RANK() OVER (PARTITION BY customer_id ORDER BY order_amount DESC) AS amount_rank
FROM orders;

--DENSE_RANK()
SELECT order_id,customer_id,order_amount,
DENSE_RANK() OVER (PARTITION BY customer_id ORDER BY order_amount DESC) AS amount_dense_rank
FROM orders;

--CALCULATING SALES PERCENTAGE
SELECT order_id,customer_id,order_amount,
SUM(order_amount) OVER () AS total_company_sales,
ROUND(order_amount / SUM(order_amount) OVER () * 100, 2) AS percent_contribution
FROM orders;

-- JOINS
--1.INNER JOIN
SELECT o.order_id,c.customer_name,o.order_amount
FROM orders o INNER JOIN customer c
ON o.customer_id = c.customer_id;

--EQUI 
SELECT o.order_id,c.customer_name,o.order_amount
FROM orders o, customer c
WHERE o.customer_id = c.customer_id;

--NATURAL JOIN
SELECT order_id,customer_name,customer_id,order_amount
FROM orders
NATURAL JOIN customer;

--LEFT JOIN
SELECT c.customer_id,c.customer_name,o.order_id,o.order_amount
FROM customer c LEFT JOIN orders o
ON c.customer_id = o.customer_id;

--RIGHT JOIN
SELECT o.order_id,c.customer_name,o.order_amount
FROM orders o RIGHT JOIN customer c
ON o.customer_id = c.customer_id;

--FULL OUTER JOIN
SELECT COALESCE(c.customer_id, o.customer_id) AS customer_id,
c.customer_name,o.order_id,o.order_amount
FROM customer c FULL OUTER JOIN orders o
ON c.customer_id = o.customer_id;

--SELF JOIN
SELECT 
o1.order_id AS order1,
o2.order_id AS order2,
o1.order_amount AS amount1,
o2.order_amount AS amount2
FROM orders o1
JOIN orders o2
ON o1.customer_id = o2.customer_id
AND o1.order_id <> o2.order_id;

--CROSS JOIN OR CARTESIAN JOIN
SELECT c.customer_name,o.order_id,o.order_amount
FROM customer c
CROSS JOIN orders o;

--UNION
SELECT * FROM customer c LEFT JOIN orders o ON c.customer_id = o.customer_id
UNION
SELECT * FROM customer c RIGHT JOIN orders o ON c.customer_id = o.customer_id;














    



    







