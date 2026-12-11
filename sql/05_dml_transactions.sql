BEGIN;

INSERT INTO sc.repair_orders
    (client_id, device_id, employee_id, accept_date, status)
VALUES
    (1, 1, 4, CURRENT_DATE, 'Новый')
RETURNING order_id;

INSERT INTO sc.order_items (order_id, service_id, price, quantity) VALUES
(51, 1, 500.00, 1),
(51, 2, 1200.00, 1);

COMMIT;

BEGIN;

UPDATE sc.repair_orders
SET status = 'В работе',
    employee_id = 1
WHERE order_id = 51;

SELECT order_id, status, employee_id
FROM sc.repair_orders
WHERE order_id = 51;

COMMIT;

BEGIN;

DELETE FROM sc.order_items WHERE order_id = 51;
DELETE FROM sc.repair_orders WHERE order_id = 51;

SELECT COUNT(*) FROM sc.repair_orders WHERE order_id = 51;
SELECT COUNT(*) FROM sc.order_items WHERE order_id = 51;

COMMIT;

BEGIN;

INSERT INTO sc.repair_orders
    (client_id, device_id, employee_id, accept_date, status)
VALUES
    (2, 3, 4, CURRENT_DATE, 'Новый')
RETURNING order_id;

INSERT INTO sc.order_items (order_id, service_id, price, quantity) VALUES
(52, 1, 500.00, 1);

SELECT * FROM sc.repair_orders WHERE order_id = 52;

ROLLBACK;

SELECT * FROM sc.repair_orders WHERE order_id = 52;
SELECT * FROM sc.order_items WHERE order_id = 52;
