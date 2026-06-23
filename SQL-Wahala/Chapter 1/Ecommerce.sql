use Ecommerce;
CREATE TABLE product (
	id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price VARCHAR(100)
    );

CREATE TABLE orders (
	id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    quantity VARCHAR(100)
    );

CREATE TABLE users (
	id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE
    );


