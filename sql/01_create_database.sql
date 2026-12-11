DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'service_center_user') THEN
        CREATE ROLE service_center_user WITH LOGIN PASSWORD 'YOUR_PASSWORD_HERE';
    END IF;
END
$$;

DROP DATABASE IF EXISTS service_center_db;
CREATE DATABASE service_center_db
    OWNER = service_center_user
    ENCODING = 'UTF8'
    LC_COLLATE = 'ru_RU.UTF-8'
    LC_CTYPE = 'ru_RU.UTF-8';

CREATE SCHEMA IF NOT EXISTS sc AUTHORIZATION service_center_user;
