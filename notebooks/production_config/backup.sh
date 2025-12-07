#!/bin/bash

set -e

BACKUP_DIR="/backups"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="neo4j_backup_${DATE}"

echo "🚀 Начало резервного копирования Neo4j"
echo "📁 Директория бэкапа: ${BACKUP_DIR}/${BACKUP_NAME}"

mkdir -p "${BACKUP_DIR}/${BACKUP_NAME}"

# Функция для выполнения бэкапа одного экземпляра
backup_instance() {
    local instance=$1
    local port=$2
    
    echo "📦 Бэкап экземпляра ${instance}..."
    
    # Используем neo4j-admin для бэкапа
    docker exec ${instance} neo4j-admin backup         --from=neo4j-core1:6362         --backup-dir=/backups         --name=${BACKUP_NAME}         --pagecache=4G
    
    echo "✅ Бэкап ${instance} завершен"
}

# Бэкап всех core экземпляров
for instance in neo4j-core1 neo4j-core2 neo4j-core3; do
    backup_instance ${instance} 6362
done

# Копирование логов
echo "📋 Копирование логов..."
for instance in neo4j-core1 neo4j-core2 neo4j-core3; do
    docker cp ${instance}:/logs "${BACKUP_DIR}/${BACKUP_NAME}/${instance}_logs"
done

# Создание архива
echo "📦 Создание архива бэкапа..."
cd ${BACKUP_DIR}
tar -czf ${BACKUP_NAME}.tar.gz ${BACKUP_NAME}
rm -rf ${BACKUP_NAME}

# Удаление старых бэкапов (старше 30 дней)
echo "🧹 Очистка старых бэкапов..."
find ${BACKUP_DIR} -name "neo4j_backup_*.tar.gz" -mtime +30 -delete

# Отправка в облако (пример для AWS S3)
if command -v aws &> /dev/null; then
    echo "☁️ Отправка в AWS S3..."
    aws s3 cp "${BACKUP_DIR}/${BACKUP_NAME}.tar.gz" s3://neo4j-backups-production/
    echo "✅ Бэкап успешно отправлен в облако"
fi

echo "🎉 Резервное копирование успешно завершено!"
echo "💾 Размер бэкапа: $(du -h "${BACKUP_DIR}/${BACKUP_NAME}.tar.gz" | cut -f1)"
echo "⏰ Время выполнения: $SECONDS секунд"

exit 0
