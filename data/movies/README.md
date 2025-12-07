# Movies Dataset

Официальный датасет Neo4j с фильмами, актерами и режиссерами.

## Источник
https://github.com/neo4j-graph-examples/movies

## Структура данных

### movies.csv
- movieId: уникальный ID фильма
- title: название фильма
- released: год выпуска
- tagline: слоган

### actors.csv
- actorId: уникальный ID актера
- name: имя актера
- born: год рождения

### directors.csv
- directorId: уникальный ID режиссера
- name: имя режиссера
- born: год рождения

### acted_in.csv
- actorId: ID актера
- movieId: ID фильма
- role: роль в фильме

### directed.csv
- directorId: ID режиссера
- movieId: ID фильма