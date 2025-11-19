# CUSTOMER_ORDERS_ANALYSIS_SQL
SQL project demonstrating master-child table relationships using CUSTOMER and ORDERS tables with practical examples of JOINs, aggregate functions, and analytical (window) functions. Includes hands-on queries used for data analysis and reporting.
# SQL Customer & Orders Data Analysis

## Project Structure

# DDL TABLE CREATION SCRIPTS
# CUSTOMER TABLE (MASTER TABLE/PARENT TABLE)
--CREATING CUSTOMER TABLE
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR2(50),
    city VARCHAR2(50)
);

# ORDERS TABLE (CHILD TABLE)
--CREATING ORDERS
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_amount NUMBER(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

# INSERTING ROWS IN CUSTOMER AND ORDERS TABLES

# INSERTING DATA(ROWS) IN CUSTOMER TABLE
INSERT INTO customer (customer_id, customer_name, city) VALUES (1, 'Ravi Kumar', 'Hyderabad');
INSERT INTO customer (customer_id, customer_name, city) VALUES (2, 'Anjali Sharma', 'Mumbai');
INSERT INTO customer (customer_id, customer_name, city) VALUES (3, 'Amit Singh', 'Delhi');
INSERT INTO customer (customer_id, customer_name, city) VALUES (4, 'Priya Verma', 'Bangalore');
INSERT INTO customer (customer_id, customer_name, city) VALUES (5, 'Rahul Jain', 'Chennai');

# INSERTING ROWS IN ORDERS TABLE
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

This project demonstrates **Master–Child database relationship** using:
- **Master Table:** Customer
- **Child Table:** Orders  
and showcases real-time SQL data analysis using:

✔ All types of **JOINs (INNER, EQUI, NATURAL, SELF, CROSS, LEFT, RIGHT)**  
✔ **Aggregate functions** (SUM, AVG, COUNT, MAX, MIN)  
✔ **GROUP BY** and **HAVING**  
✔ **Analytical / Window functions** (ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD, NTILE, SUM OVER)

---




