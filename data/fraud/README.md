# Fraud Detection Dataset

Синтетический датасет для обнаружения мошенничества в финансовых транзакциях.

## Источник
https://github.com/neo4j-graph-examples/fraud-detection

## Структура данных

### customers.csv
- customerId: уникальный ID клиента
- name: имя клиента
- age: возраст
- location: местоположение
- riskScore: оценка риска (0-100)

### merchants.csv
- merchantId: уникальный ID мерчанта
- name: название мерчанта
- category: категория бизнеса
- location: местоположение
- riskScore: оценка риска (0-100)

### transactions.csv
- transactionId: уникальный ID транзакции
- customerId: ID клиента
- merchantId: ID мерчанта
- amount: сумма транзакции
- timestamp: временная метка
- isFraud: признак мошенничества (0/1)

### transfers.csv
- transferId: уникальный ID перевода
- fromCustomerId: ID отправителя
- toCustomerId: ID получателя
- amount: сумма перевода
- timestamp: временная метка
- isFraud: признак мошенничества (0/1)

## Особенности датасета
- Данные сгенерированы с использованием реальных паттернов мошенничества
- Включает аномальные транзакции и подозрительные связи между клиентами
- Подходит для тестирования графовых алгоритмов обнаружения мошенничества