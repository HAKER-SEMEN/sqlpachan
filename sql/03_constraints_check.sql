INSERT INTO sc.clients (full_name, phone) VALUES (NULL, '+7000');

INSERT INTO sc.clients (full_name, phone, email) VALUES
    ('Иванов И.И.', '+79000000001', 'test@mail.ru'),
    ('Петров П.П.', '+79000000001', 'other@mail.ru');

INSERT INTO sc.services (name, base_price) VALUES ('Тест', -100);

DELETE FROM sc.clients WHERE client_id = 1;
