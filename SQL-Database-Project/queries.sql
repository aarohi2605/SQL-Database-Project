CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50),
    department VARCHAR2(50),
    salary NUMBER
);

CREATE TABLE sale_s (
    sale_id NUMBER PRIMARY KEY,
    emp_id NUMBER,
    region VARCHAR2(50),
    sales_amount NUMBER,
    sale_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

INSERT INTO employees VALUES (1, 'Amit', 'Sales', 50000);
INSERT INTO employees VALUES (2, 'Riya', 'Marketing', 45000);
INSERT INTO employees VALUES (3, 'Karan', 'Sales', 55000);

INSERT INTO sale_s VALUES (101, 1, 'North', 70000, DATE '2026-01-10');
INSERT INTO sale_s VALUES (102, 3, 'South', 85000, DATE '2026-01-15');

SELECT * FROM employees;

SELECT * FROM employees
WHERE department = 'Sales';

SELECT employees.emp_name,
       sale_s.region,
       sale_s.sales_amount
FROM employees
JOIN sale_s
ON employees.emp_id = sale_s.emp_id;

SELECT region,
       SUM(sales_amount) AS total_sales
FROM sale_s
GROUP BY region;

SELECT AVG(salary) AS average_salary
FROM employees;

SELECT employees.emp_name,
       SUM(sale_s.sales_amount) AS total_sales
FROM employees
JOIN sale_s
ON employees.emp_id = sale_s.emp_id
GROUP BY employees.emp_name;