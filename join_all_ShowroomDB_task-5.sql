CREATE TABLE cars (
    id SERIAL PRIMARY KEY,
    make VARCHAR(50),
    model VARCHAR(50),
    year INT,
    price DECIMAL(10, 2)
);

INSERT INTO cars (make, model, year, price) VALUES
('Toyota', 'Camry', 2020, 24000.00),
('Honda', 'Civic', 2019, 22000.00),
('Ford', 'Mustang', 2021, 26000.00),
('Chevrolet', 'Malibu', 2018, 21000.00),
('Nissan', 'Altima', 2020, 23000.00);

SELECT * FROM cars;

create TABLE models (
    id SERIAL PRIMARY KEY,
    model_name VARCHAR(50),
    manufacturer VARCHAR(50),
    year INT
);

INSERT INTO models (model_name, manufacturer, year) VALUES
('Camry', 'Toyota', 2020),
('Civic', 'Honda', 2019),
('Mustang', 'Ford', 2021),
('Malibu', 'Chevrolet', 2018),
('Altima', 'Nissan', 2020);

SELECT * FROM models;

-- inner join
SELECT cars.id, cars.make, cars.model, models.manufacturer
FROM cars
INNER JOIN models ON cars.model = models.model_name;

-- left join
SELECT cars.id, cars.make, cars.model, models.manufacturer
FROM cars
LEFT JOIN models ON cars.model = models.model_name;

-- right join
SELECT cars.id, cars.make, cars.model, models.manufacturer
FROM cars
RIGHT JOIN models ON cars.model = models.model_name;

-- full join
SELECT cars.id, cars.make, cars.model, models.manufacturer
FROM cars
FULL JOIN models ON cars.model = models.model_name;