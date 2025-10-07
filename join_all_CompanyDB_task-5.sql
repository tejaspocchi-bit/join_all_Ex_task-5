CREATE table employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    position VARCHAR(100),
    hire_date DATE
);

INSERT INTO employees (name, position, hire_date) VALUES
('Alice Johnson', 'Software Engineer', '2022-01-15'),
('Bob Smith', 'Data Analyst', '2021-03-22'),
('Charlie Brown', 'Product Manager', '2020-07-30'), 
('Diana Prince', 'UX Designer', '2019-11-12'),
('Ethan Hunt', 'DevOps Engineer', '2023-02-05'),
('Fiona Gallagher', 'HR Specialist', '2018-05-19'),
('George Martin', 'Marketing Coordinator', '2021-09-14'),
('Hannah Lee', 'Sales Executive', '2020-12-01'),
('Ian Somerhalder', 'Customer Support', '2019-04-23'),
('Jane Doe', 'Business Analyst', '2022-06-17');

SELECT * FROM employees;

CREATE table departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(100)
);

INSERT INTO departments (name, location) VALUES
('Engineering', 'New York'),
('Marketing', 'San Francisco'),
('Sales', 'Chicago'),
('Human Resources', 'Boston'),
('Customer Support', 'Austin'),
('Operations', 'Miami');

SELECT * FROM departments;

-- Inner Join

SELECT e.name AS employee_name, d.name AS department_name
FROM employees e
JOIN departments d ON e.id = d.id;

-- Left Join
SELECT e.name AS employee_name, d.name AS department_name
FROM employees e
LEFT JOIN departments d ON e.id = d.id;

-- Right Join
SELECT e.name AS employee_name, d.name AS department_name
FROM employees e
RIGHT JOIN departments d ON e.id = d.id;

-- Full Outer Join
SELECT e.name AS employee_name, d.name AS department_name
FROM employees e
FULL OUTER JOIN departments d ON e.id = d.id;

