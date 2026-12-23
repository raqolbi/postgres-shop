DROP TABLE IF EXISTS products;

CREATE TABLE products (
    name      text,
    category  text,
    price     integer,
    stock     integer,
    added_on  date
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
