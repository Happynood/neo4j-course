#!/bin/bash

echo "🚀 Начинаем установку Neo4j курса..."

# Проверяем наличие Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker не установлен. Пожалуйста, установите Docker и Docker Compose:"
    echo "   https://docs.docker.com/get-docker/"
    echo "   https://docs.docker.com/compose/install/"
    exit 1
fi

echo "✅ Docker установлен"

# Создаем папки для данных
mkdir -p data/movies
mkdir -p data/fraud
mkdir -p notebooks

echo "📁 Созданы необходимые директории"

# Загружаем датасет Movies
echo "📥 Загружаем датасет Movies..."
if [ ! -f "data/movies/movies.csv" ]; then
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/movies/main/data/movies.csv" -o "data/movies/movies.csv"
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/movies/main/data/actors.csv" -o "data/movies/actors.csv"
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/movies/main/data/directors.csv" -o "data/movies/directors.csv"
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/movies/main/data/acted_in.csv" -o "data/movies/acted_in.csv"
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/movies/main/data/directed.csv" -o "data/movies/directed.csv"
    echo "✅ Датасет Movies успешно загружен"
else
    echo "✅ Датасет Movies уже загружен"
fi

# Загружаем датасет для обнаружения мошенничества
echo "📥 Загружаем датасет для обнаружения мошенничества..."
if [ ! -f "data/fraud/transactions.csv" ]; then
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/fraud-detection/main/data/transactions.csv" -o "data/fraud/transactions.csv"
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/fraud-detection/main/data/customers.csv" -o "data/fraud/customers.csv"
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/fraud-detection/main/data/merchants.csv" -o "data/fraud/merchants.csv"
    curl -L "https://raw.githubusercontent.com/neo4j-graph-examples/fraud-detection/main/data/transfers.csv" -o "data/fraud/transfers.csv"
    echo "✅ Датасет мошенничества успешно загружен"
else
    echo "✅ Датасет мошенничества уже загружен"
fi

# Запускаем Docker контейнеры
echo "🐳 Запускаем Neo4j в Docker..."
docker-compose up -d

# Ждем пока Neo4j запустится
echo "⏳ Ждем запуска Neo4j (30 секунд)..."
sleep 30

# Проверяем статус
if docker-compose ps | grep "Up"; then
    echo "✅ Neo4j успешно запущен!"
    echo ""
    echo "🌐 Neo4j Browser доступен по: http://localhost:7474"
    echo "👤 Логин: neo4j"
    echo "🔑 Пароль: password"
    echo ""
    echo "🎉 Установка завершена! Теперь вы можете:"
    echo "   1. Установить Python зависимости: pip install -r requirements.txt"
    echo "   2. Запустить Jupyter: jupyter notebook"
    echo "   3. Начать проходить уроки в папке notebooks/"
else
    echo "❌ Neo4j не запустился. Проверьте логи:"
    docker-compose logs
    exit 1
fi