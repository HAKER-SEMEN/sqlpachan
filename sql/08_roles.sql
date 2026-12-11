BEGIN;

DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'operator') THEN
        CREATE ROLE operator WITH LOGIN PASSWORD 'operator_pass_2026';
    END IF;
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'observer') THEN
        CREATE ROLE observer WITH LOGIN PASSWORD 'observer_pass_2026';
    END IF;
END
$$;

GRANT USAGE ON SCHEMA sc TO operator;
GRANT USAGE ON SCHEMA sc TO observer;

GRANT SELECT ON ALL TABLES IN SCHEMA sc TO operator;

GRANT INSERT, UPDATE ON sc.clients        TO operator;
GRANT INSERT, UPDATE ON sc.devices        TO operator;
GRANT INSERT, UPDATE ON sc.repair_orders  TO operator;
GRANT INSERT, UPDATE ON sc.order_items    TO operator;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA sc TO operator;

GRANT SELECT ON ALL TABLES IN SCHEMA sc TO observer;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON DATABASE service_center_db FROM PUBLIC;
GRANT CONNECT ON DATABASE service_center_db TO operator;
GRANT CONNECT ON DATABASE service_center_db TO observer;

COMMIT;
