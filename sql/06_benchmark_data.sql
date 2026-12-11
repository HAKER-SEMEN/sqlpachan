BEGIN;

INSERT INTO sc.repair_orders
    (client_id, device_id, employee_id, accept_date, status, issue_date)
SELECT
    1 + (random() * 19)::int AS client_id,
    1 + (random() * 29)::int AS device_id,
    1 + (random() * 4)::int  AS employee_id,
    DATE '2024-01-01' + (random() * 700)::int AS accept_date,
    (ARRAY['Новый', 'В работе', 'Ожидает запчастей', 'Готов', 'Выдан'])
        [1 + (random() * 4)::int] AS status,
    CASE
        WHEN random() < 0.8
        THEN DATE '2024-01-05' + (random() * 710)::int
        ELSE NULL
    END AS issue_date
FROM generate_series(1, 10000);

INSERT INTO sc.order_items (order_id, service_id, price, quantity)
SELECT
    ro.order_id,
    1 + (random() * 9)::int AS service_id,
    (ARRAY[500, 800, 1000, 1200, 1500, 1800, 2000, 2500, 3500, 4500])
        [1 + (random() * 9)::int] AS price,
    1 + (random() * 2)::int AS quantity
FROM sc.repair_orders ro
WHERE ro.order_id > 50
  AND random() < 0.7;

ANALYZE sc.repair_orders;
ANALYZE sc.order_items;
ANALYZE sc.clients;
ANALYZE sc.devices;
ANALYZE sc.employees;
ANALYZE sc.services;

COMMIT;
