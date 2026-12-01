CREATE SCHEMA IF NOT EXISTS kenya_store;

CREATE TABLE kenya_store.customers (
    customer_id INTEGER PRIMARY KEY,
    full_name   VARCHAR(100),
    gender      VARCHAR(10),
    county      VARCHAR(50),
    signup_date DATE
);

CREATE TABLE kenya_store.orders (
    order_id       INTEGER PRIMARY KEY,
    customer_id    INTEGER REFERENCES kenya_store.customers(customer_id),
    order_date     DATE,
    product        VARCHAR(100),
    category       VARCHAR(50),
    amount         NUMERIC(12,2),
    payment_method VARCHAR(30),
    status         VARCHAR(20)
);