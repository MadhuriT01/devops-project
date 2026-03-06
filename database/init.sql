CREATE DATABASE company;

USE company;

CREATE TABLE employee(
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50),
role VARCHAR(50)
);

INSERT INTO employee(name,role)
VALUES ('Madhuri','DevOps Engineer');