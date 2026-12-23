-- The shop: products, customers, and who ordered what.
-- Begin with an empty database, whatever was in it before.
DROP SCHEMA public CASCADE;
CREATE SCHEMA public;

CREATE TABLE categories (
    id    integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name  text NOT NULL UNIQUE
);

CREATE TABLE products (
    id           integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id  integer NOT NULL REFERENCES categories (id),
    name         text NOT NULL UNIQUE,
    price        integer NOT NULL CHECK (price > 0),
    stock        integer NOT NULL DEFAULT 0 CHECK (stock >= 0),
    added_on     date NOT NULL DEFAULT current_date
);

CREATE TABLE customers (
    id         integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       text NOT NULL,
    email      text NOT NULL UNIQUE,
    city       text,
    joined_on  date NOT NULL DEFAULT current_date
);

CREATE TABLE orders (
    id           integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id  integer NOT NULL REFERENCES customers (id),
    ordered_at   timestamptz NOT NULL DEFAULT now(),
    status       text NOT NULL DEFAULT 'new'
                 CHECK (status IN ('new', 'paid', 'sent', 'cancelled'))
);

CREATE TABLE order_items (
    order_id    integer REFERENCES orders (id) ON DELETE CASCADE,
    product_id  integer REFERENCES products (id),
    quantity    integer NOT NULL CHECK (quantity > 0),
    -- What the customer paid, not what the product costs today.
    price       integer NOT NULL CHECK (price >= 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO categories (name) VALUES ('home'), ('kitchen'), ('paper'), ('writing');

INSERT INTO products (category_id, name, price, stock, added_on) VALUES
    (3, 'Notebook A5',      25000,  40, '2026-01-10'),
    (3, 'Notebook A4',      38000,  25, '2026-01-10'),
    (3, 'Sketchbook',       62000,   8, '2026-03-02'),
    (4, 'Ballpoint pen',     4500, 200, '2026-01-10'),
    (4, 'Fountain pen',    185000,   3, '2026-05-21'),
    (4, 'Pencil 2B',         3000, 150, '2026-01-10'),
    (4, 'Coloured pencils', 74000,  12, '2026-06-15'),
    (2, 'Ceramic mug',      55000,  18, '2026-04-08'),
    (2, 'Tea towel',        32000,   0, '2026-04-08'),
    (1, 'Desk lamp',       210000,   5, '2026-07-30');

INSERT INTO customers (name, email, city, joined_on) VALUES
    ('Ana',   'ana@example.com',   'Bandung',  '2026-08-20'),
    ('Budi',  'budi@example.com',  'Jakarta',  '2026-09-01'),
    ('Citra', 'citra@example.com', 'Surabaya', '2026-09-28'),
    ('Dewi',  'dewi@example.com',  'Bandung',  '2026-10-14'),
    ('Eko',   'eko@example.com',   NULL,       '2026-12-01'),
    ('Fitri', 'fitri@example.com', 'Jakarta',  '2026-12-15');

INSERT INTO orders (customer_id, ordered_at, status) VALUES
    (1, '2026-09-03 10:15+07', 'sent'),
    (2, '2026-09-15 19:40+07', 'sent'),
    (1, '2026-10-02 08:05+07', 'sent'),
    (3, '2026-10-11 13:30+07', 'sent'),
    (2, '2026-10-20 21:10+07', 'sent'),
    (4, '2026-10-28 16:45+07', 'sent'),
    (1, '2026-11-01 00:20+07', 'sent'),
    (3, '2026-11-12 11:00+07', 'sent'),
    (2, '2026-11-19 20:25+07', 'cancelled'),
    (4, '2026-11-30 09:50+07', 'sent'),
    (1, '2026-12-04 14:35+07', 'paid'),
    (5, '2026-12-10 06:30+07', 'new');

INSERT INTO order_items (order_id, product_id, quantity, price)
SELECT v.order_id, p.id, v.quantity, p.price
FROM (VALUES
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
    (12, 4, 3), (12, 8, 1)
) AS v (order_id, product_id, quantity)
JOIN products p ON p.id = v.product_id;
