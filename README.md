# Neo4j Graph Database Course

![License](https://img.shields.io/badge/license-MIT-blue.svg) ![Python](https://img.shields.io/badge/python-3.8%2B-blue) ![Docker](https://img.shields.io/badge/docker-20.10%2B-blue) ![Neo4j](https://img.shields.io/badge/neo4j-5.12.0-brightgreen) ![Jupyter](https://img.shields.io/badge/jupyter-notebook-orange) ![Last commit](https://img.shields.io/github/last-commit/happynood/neo4j-course) ![Code size](https://img.shields.io/github/languages/code-size/happynood/neo4j-course) ![Issues](https://img.shields.io/github/issues/happynood/neo4j-course)

Курс по изучению графовой базы данных Neo4j на открытых данных. Курс включает работу с датасетом Movies (официальный датасет Neo4j) и датасетом для обнаружения мошенничества.

## 🚀 Быстрый старт

1. Клонируйте репозиторий:
```bash
git clone https://github.com/happynood/neo4j-course.git
cd neo4j-course
```

2. Запустите setup скрипт для загрузки Docker образов:
```bash
chmod +x setup.sh
./setup.sh
```

3. Установите зависимости Python:
```bash
pip install -r requirements.txt
```

4. Запустите Jupyter Notebook:
```bash
jupyter notebook
```

5. Откройте папку `notebooks/` и начните проходить уроки в порядке номеров.

## 📂 Структура репозитория

```
neo4j-course/
├── notebooks/              # Jupyter notebooks с уроками
├── data/                   # Исходные данные для курса
│   ├── movies/            # Датасет Movies (Neo4j)
│   └── fraud/             # Датасет для обнаружения мошенничества
├── production_config/     # Production-конфигурация для развертывания
│   ├── docker-compose.prod.yml
│   ├── nginx.conf
│   ├── backup.sh
│   ├── SCALING.md
│   └── ...                # Другие production файлы
├── setup.sh               # Скрипт для установки Docker
├── docker-compose.yml     # Конфигурация Docker для Neo4j
├── requirements.txt       # Зависимости Python
└── README.md              # Этот файл
```

## 🐳 Docker конфигурация

Курс использует Docker для запуска Neo4j. После выполнения `setup.sh` будет запущен контейнер с Neo4j доступный по:
- **Браузер Neo4j**: http://localhost:7474
- **Логин**: neo4j
- **Пароль**: password

## 📚 Содержание курса

### Модуль 1: Введение в Neo4j
- Основы графовых баз данных
- Установка и настройка Neo4j
- Cypher запросы: базовый синтаксис

### Модуль 2: Датасет Movies
- Загрузка данных о фильмах, актерах и режиссерах
- Базовые запросы для анализа связей
- Визуализация графов

### Модуль 3: Продвинутые запросы с Movies
- Паттерн матчинг и сложные связи
- Агрегации и подсчеты
- Оптимизация запросов

### Модуль 4: Датасет для обнаружения мошенничества
- Загрузка и анализ финансовых транзакций
- Обнаружение аномальных паттернов
- Графовые алгоритмы для фрод-детекции

### Модуль 5: Продвинутый анализ мошенничества
- Community detection
- Centrality algorithms
- Построение графов мошеннических схем

### Модуль 6: Реальные приложения
- Интеграция с Python
- Машинное обучение на графах
- **Production-развертывание**: кластеризация, мониторинг, backup
- Проект: построение end-to-end системы обнаружения мошенничества

## 🏗️ Production-конфигурация

В директории `production_config/` содержатся файлы для развертывания Neo4j в production-среде. Эта конфигурация включает:

### 📁 Структура production_config/
```
production_config/
├── docker-compose.prod.yml    # Production конфигурация кластера
├── nginx.conf                # Конфигурация балансировщика нагрузки
├── backup.sh                 # Скрипт автоматизированного резервного копирования
├── prometheus.yml            # Конфигурация мониторинга
├── SCALING.md                # Документация по масштабированию
├── README.md                 # Инструкции по развертыванию
└── grafana/                  # Конфигурация дашбордов Grafana
```

### 🎯 Ключевые возможности

- **Высокая доступность**: 3-node кластер с Causal Clustering
- **Масштабирование чтения**: Read Replicas для распределения нагрузки
- **Автоматические бэкапы**: Ежедневные бэкапы с отправкой в облако
- **Мониторинг**: Интеграция с Prometheus и Grafana
- **Безопасность**: TLS, RBAC, аудит логов
- **Балансировка нагрузки**: Nginx для распределения запросов

### 🚀 Как использовать

```bash
# Перейти в production конфигурацию
cd production_config

# Запустить production кластер
docker-compose -f docker-compose.prod.yml up -d

# Запустить резервное копирование
./backup.sh
```

### 📊 Мониторинг
- **Grafana Dashboard**: http://localhost:3000
- **Prometheus**: http://localhost:9090
- **Neo4j Browser (Write)**: https://write.neo4j.example.com
- **Neo4j Browser (Read)**: https://read.neo4j.example.com

> **Важно**: Перед использованием в production необходимо:
> 1. Изменить все пароли по умолчанию
> 2. Настроить SSL сертификаты
> 3. Сконфигурировать firewall правила
> 4. Настроить мониторинг и алертинг
> 5. Протестировать disaster recovery процедуры

## 🛠 Требования

- Docker и Docker Compose
- Python 3.8+
- Jupyter Notebook
- Браузер с поддержкой JavaScript
- **Для production**: 16+ GB RAM, 4+ CPU cores, SSD storage

## 💾 Используемые датасеты

1. **Movies Dataset** - официальный датасет Neo4j с фильмами, актерами и режиссерами
2. **Fraud Detection Dataset** - синтетический датасет финансовых транзакций для обнаружения мошенничества

## 🤝 Вклад в проект

PRs приветствуются! Если вы хотите добавить новые уроки или улучшить существующие, пожалуйста, создайте issue или pull request.

## 📄 Лицензия

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

MIT License - свободно используйте, изучайте и модифицируйте этот курс.

---

Курс создан для личного изучения Neo4j. Все материалы являются обучающими и могут быть использованы для некоммерческих целей. Production-конфигурация предназначена исключительно для образовательных целей и требует дополнительной настройки перед использованием в реальных production-средах.