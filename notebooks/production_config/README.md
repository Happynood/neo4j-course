# Production развертывание Neo4j

## 🚀 Быстрый старт

```bash
# Запуск production кластера
docker-compose -f docker-compose.prod.yml up -d

# Проверка статуса
docker-compose -f docker-compose.prod.yml ps

# Доступ к Grafana
http://localhost:3000 (admin/grafana_secure_password)
```

## 📋 Требуемая конфигурация

1. **SSL сертификаты**:
   - Разместите ваши SSL сертификаты в директории `ssl/`:
     - `fullchain.pem`
     - `privkey.pem`

2. **Переменные окружения**:
   - Измените все пароли по умолчанию в docker-compose.prod.yml
   - Настройте правильные доменные имена в nginx.conf

3. **Конфигурация бэкапов**:
   - Настройте учетные данные AWS для S3 бэкапов
   - Настройте cron задачу для ежедневных бэкапов:
     ```bash
     0 2 * * * /path/to/backup.sh
     ```

## 🔒 Усиление безопасности

Перед развертыванием в production:

1. **Измените все пароли по умолчанию**
2. **Настройте правила брандмауэра**
3. **Включите аудит логов**
4. **Настройте мониторинг и оповещения**
5. **Настройте проверку бэкапов**

## 📊 URL мониторинга

- **Grafana Dashboard**: http://localhost:3000
- **Prometheus**: http://localhost:9090
- **Neo4j Browser (Запись)**: https://write.neo4j.example.com
- **Neo4j Browser (Чтение)**: https://read.neo4j.example.com
- **Проверка здоровья**: http://health.neo4j.example.com/health

## 🚨 Аварийные процедуры

Подробные процедуры восстановления после аварии смотрите в файле SCALING.md.