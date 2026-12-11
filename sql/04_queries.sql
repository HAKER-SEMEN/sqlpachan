SELECT c.client_id, c.full_name, COUNT(d.device_id) AS device_count
FROM sc.clients c
LEFT JOIN sc.devices d ON c.client_id = d.client_id
GROUP BY c.client_id, c.full_name
ORDER BY device_count DESC, c.full_name;

SELECT ro.order_id, c.full_name AS client,
       d.brand || ' ' || d.model AS device,
       e.full_name AS master, ro.accept_date, ro.status
FROM sc.repair_orders ro
JOIN sc.clients c ON ro.client_id = c.client_id
JOIN sc.devices d ON ro.device_id = d.device_id
JOIN sc.employees e ON ro.employee_id = e.employee_id
WHERE ro.status IN ('Новый', 'В работе', 'Ожидает запчастей', 'Готов')
ORDER BY ro.accept_date DESC;

SELECT s.name, COUNT(oi.item_id) AS order_count,
       SUM(oi.price * oi.quantity) AS total_revenue
FROM sc.services s
JOIN sc.order_items oi ON s.service_id = oi.service_id
GROUP BY s.service_id, s.name
ORDER BY order_count DESC
LIMIT 5;

SELECT TO_CHAR(ro.accept_date, 'YYYY-MM') AS month,
       COUNT(DISTINCT ro.order_id) AS orders_count,
       SUM(oi.price * oi.quantity) AS revenue
FROM sc.repair_orders ro
JOIN sc.order_items oi ON ro.order_id = oi.order_id
WHERE ro.status = 'Выдан'
GROUP BY TO_CHAR(ro.accept_date, 'YYYY-MM')
ORDER BY month;

SELECT e.full_name, e.position,
       COUNT(DISTINCT ro.order_id) AS completed_orders,
       ROUND(AVG(sub.total), 2) AS avg_order_cost
FROM sc.employees e
JOIN sc.repair_orders ro ON e.employee_id = ro.employee_id
JOIN (
    SELECT order_id, SUM(price * quantity) AS total
    FROM sc.order_items
    GROUP BY order_id
) sub ON ro.order_id = sub.order_id
WHERE ro.status = 'Выдан'
GROUP BY e.employee_id, e.full_name, e.position
ORDER BY completed_orders DESC;

SELECT c.full_name, c.phone, COUNT(DISTINCT ro.order_id) AS visits
FROM sc.clients c
JOIN sc.repair_orders ro ON c.client_id = ro.client_id
GROUP BY c.client_id, c.full_name, c.phone
HAVING COUNT(DISTINCT ro.order_id) > 2
ORDER BY visits DESC;

SELECT ro.order_id, ro.accept_date, ro.issue_date, ro.status,
       s.name AS service, oi.price, oi.quantity,
       (oi.price * oi.quantity) AS subtotal
FROM sc.devices d
JOIN sc.repair_orders ro ON d.device_id = ro.device_id
JOIN sc.order_items oi ON ro.order_id = oi.order_id
JOIN sc.services s ON oi.service_id = s.service_id
WHERE d.serial_number = 'SN-AS-001'
ORDER BY ro.accept_date, ro.order_id, s.name;

SELECT d.device_type,
       COUNT(DISTINCT ro.order_id) AS orders,
       ROUND(AVG(sub.total), 2) AS avg_check
FROM sc.repair_orders ro
JOIN sc.devices d ON ro.device_id = d.device_id
JOIN (
    SELECT order_id, SUM(price * quantity) AS total
    FROM sc.order_items
    GROUP BY order_id
) sub ON ro.order_id = sub.order_id
GROUP BY d.device_type
ORDER BY avg_check DESC;

SELECT ro.order_id, c.full_name AS client, c.phone,
       d.brand || ' ' || COALESCE(d.model, '') AS device,
       ro.accept_date,
       sub.total AS order_sum
FROM sc.repair_orders ro
JOIN sc.clients c ON ro.client_id = c.client_id
JOIN sc.devices d ON ro.device_id = d.device_id
JOIN (
    SELECT order_id, SUM(price * quantity) AS total
    FROM sc.order_items
    GROUP BY order_id
) sub ON ro.order_id = sub.order_id
WHERE ro.status = 'Готов' AND ro.issue_date IS NULL
ORDER BY ro.accept_date;

SELECT DISTINCT c.full_name, c.phone, sub.total AS order_sum
FROM sc.clients c
JOIN sc.repair_orders ro ON c.client_id = ro.client_id
JOIN (
    SELECT order_id, SUM(price * quantity) AS total
    FROM sc.order_items
    GROUP BY order_id
) sub ON ro.order_id = sub.order_id
WHERE sub.total > (
    SELECT AVG(order_total) FROM (
        SELECT SUM(price * quantity) AS order_total
        FROM sc.order_items
        GROUP BY order_id
    ) t
)
ORDER BY order_sum DESC;
