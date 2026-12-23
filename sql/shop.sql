-- The shop: products, customers, and who ordered what.
-- Begin with an empty database, whatever was in it before.
DROP SCHEMA public CASCADE;
CREATE SCHEMA public;

CREATE TABLE products (
    id        integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name      text,
    category  text,
    price     integer,
    stock     integer,
    added_on  date
);

CREATE TABLE customers (
    id         integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       text,
    city       text,
    joined_on  date
);

CREATE TABLE orders (
    id           integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id  integer REFERENCES customers (id),
    ordered_on   date
);

CREATE TABLE order_items (
    order_id    integer REFERENCES orders (id),
    product_id  integer REFERENCES products (id),
    quantity    integer,
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO products (name, category, price, stock, added_on) VALUES
    ('Notebook A5',      'paper',   25000, 40, '2026-01-10'),
    ('Notebook A4',      'paper',   38000, 25, '2026-01-10'),
    ('Sketchbook',       'paper',   62000,  8, '2026-03-02'),
    ('Ballpoint pen',    'writing',  4500, 200, '2026-01-10'),
    ('Fountain pen',     'writing', 185000,  3, '2026-05-21'),
    ('Pencil 2B',        'writing',  3000, 150, '2026-01-10'),
    ('Coloured pencils', 'writing', 74000, 12, '2026-06-15'),
    ('Ceramic mug',      'kitchen', 55000, 18, '2026-04-08'),
    ('Tea towel',        'kitchen', 32000,  0, '2026-04-08'),
    ('Desk lamp',        'home',   210000,  5, '2026-07-30');

INSERT INTO customers (name, city, joined_on) VALUES
    ('Ana',   'Bandung',  '2026-08-20'),
    ('Budi',  'Jakarta',  '2026-09-01'),
    ('Citra', 'Surabaya', '2026-09-28'),
    ('Dewi',  'Bandung',  '2026-10-14'),
    ('Eko',   NULL,       '2026-12-01'),
    ('Fitri', 'Jakarta',  '2026-12-15');

INSERT INTO orders (customer_id, ordered_on) VALUES
    (1, '2026-09-03'), (2, '2026-09-15'), (1, '2026-10-02'), (3, '2026-10-11'),
    (2, '2026-10-20'), (4, '2026-10-28'), (1, '2026-11-05'), (3, '2026-11-12'),
    (2, '2026-11-19'), (4, '2026-11-30'), (1, '2026-12-04'), (5, '2026-12-10');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
    (1, 1, 2), (1, 4, 5),
    (2, 10, 1),
    (3, 8, 2),
    (4, 2, 3), (4, 6, 10),
    (5, 4, 10),
    (6, 5, 1), (6, 1, 1),
    (7, 7, 1), (7, 3, 1),
    (8, 8, 4),
    (9, 1, 5), (9, 6, 5),
    (10, 10, 1),
    (11, 2, 2),
    (12, 4, 3), (12, 8, 1);
