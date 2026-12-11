# Словарь данных — Сервисный центр

## Таблица `clients` — Клиенты

| Поле              | Тип            | Ограничения            | Описание                          |
|-------------------|----------------|------------------------|-----------------------------------|
| client_id         | INT            | PK, AUTO_INCREMENT     | Идентификатор клиента             |
| full_name         | VARCHAR(150)   | NOT NULL               | ФИО клиента                       |
| phone             | VARCHAR(20)    | UNIQUE, NOT NULL       | Контактный телефон                |
| email             | VARCHAR(100)   | UNIQUE                 | Электронная почта                 |
| registration_date | DATE           | DEFAULT CURRENT_DATE   | Дата регистрации в системе        |

## Таблица `employees` — Сотрудники

| Поле         | Тип            | Ограничения            | Описание                          |
|--------------|----------------|------------------------|-----------------------------------|
| employee_id  | INT            | PK, AUTO_INCREMENT     | Идентификатор сотрудника          |
| full_name    | VARCHAR(150)   | NOT NULL               | ФИО сотрудника                    |
| position     | VARCHAR(50)    | NOT NULL, CHECK        | Должность (Мастер/Приёмщик/Админ) |
| phone        | VARCHAR(20)    |                        | Рабочий телефон                   |
| hire_date    | DATE           | NOT NULL               | Дата приёма на работу             |

## Таблица `devices` — Устройства клиентов

| Поле          | Тип            | Ограничения            | Описание                          |
|---------------|----------------|------------------------|-----------------------------------|
| device_id     | INT            | PK, AUTO_INCREMENT     | Идентификатор устройства          |
| client_id     | INT            | FK → clients           | Владелец устройства               |
| device_type   | VARCHAR(30)    | NOT NULL, CHECK        | Тип (Ноутбук/Смартфон/ПК/Планшет) |
| brand         | VARCHAR(50)    | NOT NULL               | Бренд                             |
| model         | VARCHAR(100)   |                        | Модель                            |
| serial_number | VARCHAR(50)    | UNIQUE                 | Серийный номер                    |

## Таблица `services` — Справочник услуг

| Поле        | Тип            | Ограничения            | Описание                          |
|-------------|----------------|------------------------|-----------------------------------|
| service_id  | INT            | PK, AUTO_INCREMENT     | Идентификатор услуги              |
| name        | VARCHAR(150)   | UNIQUE, NOT NULL       | Наименование услуги               |
| base_price  | DECIMAL(10,2)  | NOT NULL, CHECK > 0    | Базовая стоимость                 |
| norm_hours  | INT            | DEFAULT 1, CHECK > 0   | Нормо-часы                        |

## Таблица `repair_orders` — Заказы на ремонт

| Поле         | Тип            | Ограничения            | Описание                      |
|--------------|----------------|------------------------|-------------------------------|
| order_id     | INT            | PK, AUTO_INCREMENT     | Идентификатор заказа          |
| client_id    | INT            | FK → clients           | Клиент                        |
| device_id    | INT            | FK → devices           | Устройство                    |
| employee_id  | INT            | FK → employees         | Ответственный сотрудник       |
| accept_date  | DATE           | NOT NULL               | Дата приёма                   |
| status       | VARCHAR(20)    | NOT NULL, CHECK        | Статус                        |
| issue_date   | DATE           |                        | Дата выдачи                   |

## Таблица `order_items` — Позиции заказа

| Поле       | Тип            | Ограничения            | Описание                      |
|------------|----------------|------------------------|-------------------------------|
| item_id    | INT            | PK, AUTO_INCREMENT     | Идентификатор позиции         |
| order_id   | INT            | FK → repair_orders     | Заказ                         |
| service_id | INT            | FK → services          | Услуга                        |
| price      | DECIMAL(10,2)  | NOT NULL               | Фактическая цена              |
| quantity   | INT            | DEFAULT 1, CHECK > 0   | Количество                    |