CREATE INDEX IF NOT EXISTS idx_orders_status_active
    ON sc.repair_orders (status)
    WHERE status IN ('Новый', 'В работе', 'Ожидает запчастей', 'Готов');

CREATE INDEX IF NOT EXISTS idx_devices_serial_lookup
    ON sc.devices USING btree (serial_number);

CREATE INDEX IF NOT EXISTS idx_orders_client_date
    ON sc.repair_orders (client_id, accept_date DESC);

ANALYZE sc.repair_orders;
ANALYZE sc.devices;
