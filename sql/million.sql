-- The same shop after four busy years: 5,000 products, 100,000 customers and
-- a million orders. Everybody who runs this file gets the same data.
-- It takes about half a minute.
\ir shop.sql

SELECT setseed(0.42);

INSERT INTO products (category_id, name, price, stock, added_on)
SELECT 1 + n % 4,
       (ARRAY['Blue', 'Red', 'Green', 'Black', 'White', 'Yellow', 'Grey', 'Brown'])[1 + n % 8] || ' ' ||
       (ARRAY['paper', 'wooden', 'leather', 'cotton', 'ceramic', 'steel', 'glass'])[1 + n % 7] || ' ' ||
       (ARRAY['notebook', 'pen', 'mug', 'lamp', 'box', 'folder', 'ruler', 'bag', 'vase'])[1 + n % 9] || ' ' || n,
       1000 * random(2, 300),
       random(0, 500),
       date '2023-01-01' + n % 1200
FROM generate_series(11, 5000) AS n;

INSERT INTO customers (name, email, city, joined_on)
SELECT (ARRAY['Agus', 'Ayu', 'Bayu', 'Dian', 'Fajar', 'Gita', 'Hana', 'Indra', 'Joko', 'Lina',
              'Maya', 'Nadia', 'Putri', 'Rama', 'Rina', 'Sari', 'Tono', 'Wati', 'Yusuf', 'Zahra'])[random(1, 20)] || ' ' ||
       (ARRAY['Wijaya', 'Santoso', 'Lestari', 'Hidayat', 'Pratama', 'Siregar', 'Nugroho', 'Halim',
              'Kusuma', 'Saputra', 'Rahman', 'Utami', 'Setiawan', 'Maulana', 'Gunawan'])[random(1, 15)],
       'customer' || n || '@example.com',
       (ARRAY['Jakarta', 'Jakarta', 'Jakarta', 'Surabaya', 'Surabaya', 'Bandung', 'Bandung',
              'Medan', 'Semarang', 'Makassar', 'Denpasar', NULL])[random(1, 12)],
       date '2022-12-01' + n / 70
FROM generate_series(7, 100000) AS n;

-- Some customers order far more often than others, as in any shop.
INSERT INTO orders (customer_id, ordered_at, status)
SELECT 1 + floor(100000 * random() ^ 2)::integer,
       timestamptz '2023-01-01 08:00+07' + n * interval '125 seconds',
       CASE WHEN n > 997000 THEN (ARRAY['new', 'paid'])[random(1, 2)]
            WHEN random() < 0.03 THEN 'cancelled'
            ELSE 'sent' END
FROM generate_series(1, 999988) AS n;

-- One to three products in each order.
INSERT INTO order_items (order_id, product_id, quantity, price)
SELECT o.id, p.id, random(1, 5), p.price
FROM (
    SELECT id, 1 + floor(5000 * random() ^ 2)::integer AS product, random(1, 3) AS lines
    FROM orders WHERE id > 12
) AS o
CROSS JOIN LATERAL generate_series(0, o.lines - 1) AS line
JOIN products p ON p.id = 1 + (o.product + line * 37) % 5000;

VACUUM ANALYZE;
