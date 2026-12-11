BEGIN;

CREATE TABLE sc.clients (
    client_id         SERIAL PRIMARY KEY,
    full_name         VARCHAR(150) NOT NULL,
    phone             VARCHAR(20)  NOT NULL UNIQUE,
    email             VARCHAR(100) UNIQUE,
    registration_date DATE         NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE sc.employees (
    employee_id SERIAL PRIMARY KEY,
    full_name   VARCHAR(150) NOT NULL,
    position    VARCHAR(50)  NOT NULL
                  CHECK (position IN ('Мастер', 'Приёмщик', 'Администратор')),
    phone       VARCHAR(20),
    hire_date   DATE         NOT NULL
);

CREATE TABLE sc.devices (
    device_id     SERIAL PRIMARY KEY,
    client_id     INT          NOT NULL REFERENCES sc.clients(client_id)
                                  ON DELETE RESTRICT ON UPDATE CASCADE,
    device_type   VARCHAR(30)  NOT NULL
                  CHECK (device_type IN ('Ноутбук', 'Смартфон', 'ПК', 'Планшет', 'Моноблок')),
    brand         VARCHAR(50)  NOT NULL,
    model         VARCHAR(100),
    serial_number VARCHAR(50)  UNIQUE
);

CREATE TABLE sc.services (
    service_id SERIAL PRIMARY KEY,
    name       VARCHAR(150)   NOT NULL UNIQUE,
    base_price NUMERIC(10,2)  NOT NULL CHECK (base_price > 0),
    norm_hours INT            NOT NULL DEFAULT 1 CHECK (norm_hours > 0)
);

CREATE TABLE sc.repair_orders (
    order_id    SERIAL PRIMARY KEY,
    client_id   INT          NOT NULL REFERENCES sc.clients(client_id)
                               ON DELETE RESTRICT,
    device_id   INT          NOT NULL REFERENCES sc.devices(device_id)
                               ON DELETE RESTRICT,
    employee_id INT          NOT NULL REFERENCES sc.employees(employee_id)
                               ON DELETE RESTRICT,
    accept_date DATE         NOT NULL,
    status      VARCHAR(20)  NOT NULL
                  CHECK (status IN ('Новый', 'В работе', 'Ожидает запчастей', 'Готов', 'Выдан')),
    issue_date  DATE,
    CHECK (issue_date IS NULL OR issue_date >= accept_date)
);

CREATE TABLE sc.order_items (
    item_id    SERIAL PRIMARY KEY,
    order_id   INT          NOT NULL REFERENCES sc.repair_orders(order_id)
                              ON DELETE CASCADE,
    service_id INT          NOT NULL REFERENCES sc.services(service_id)
                              ON DELETE RESTRICT,
    price      NUMERIC(10,2) NOT NULL,
    quantity   INT          NOT NULL DEFAULT 1 CHECK (quantity > 0),
    UNIQUE (order_id, service_id)
);

CREATE INDEX idx_devices_client    ON sc.devices(client_id);
CREATE INDEX idx_orders_client     ON sc.repair_orders(client_id);
CREATE INDEX idx_orders_device     ON sc.repair_orders(device_id);
CREATE INDEX idx_orders_employee   ON sc.repair_orders(employee_id);
CREATE INDEX idx_orders_status     ON sc.repair_orders(status);
CREATE INDEX idx_items_order       ON sc.order_items(order_id);
CREATE INDEX idx_items_service     ON sc.order_items(service_id);

COMMIT;
