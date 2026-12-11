# Резервное копирование и восстановление БД

## Команды для выполнения в терминале

### 1. Создание резервной копии

```bash
pg_dump -U service_center_user -h localhost -Fc -f backup/database.dump service_center_db
