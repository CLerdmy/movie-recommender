# Рекомендатель для фильмов

Лабораторная работа по курсу «Современный информационный поиск». Поиск по английским описаниям с помощью multilingual-e5-small и локальной ChromaDB.

## Запуск в VS Code

Откройте проект в Dev Container и выберите ядро Python контейнера. Для офлайн-запуска нужны локальные файлы, исключённые из Git.

- [Wikipedia Movies](https://huggingface.co/datasets/Coder-Dragon/wikipedia-movies/blob/main/plots.csv) — `data/plots.csv`.
- [Модель E5](https://huggingface.co/intfloat/multilingual-e5-small/tree/614241f622f53c4eeff9890bdc4f31cfecc418b3) — файлы `config.json`, `tokenizer.json`, `model.safetensors` в `models/multilingual-e5-small/`.

Запускайте ноутбуки по порядку. В каждом можно начать с чистого ядра. Перед переходом к следующему закройте предыдущее ядро, чтобы освободить память и соединение с базой.

1. [Данные](notebooks/01_data.ipynb) — обзор таблицы, очистка и выбор 3000 сюжетов от 150 слов в пределах 512 токенов. Результат сохраняется в `data/sample.csv`. В конце описаны разметка и метрика.
2. [Векторизация и ChromaDB](notebooks/02_chroma.ipynb) — при каждом полном запуске расчёт векторов на CPU и запись коллекции `movies_e5_150` в папку `chroma_db/`.
3. [Семантический поиск](notebooks/03_search.ipynb) — пример одного запроса без фильтра.
4. [Фильтры](notebooks/04_filters.ipynb) — пример поиска драм после 2000 года.
5. [Тестирование и оценка](notebooks/05_evaluation.ipynb) — пять запросов, запись 25 рекомендаций в [ranking.csv](data/ranking.csv), проверка фильтров и расчёт Precision@5 по [разметке](data/relevance.csv).

После создания базы ноутбуки 03, 04 и 05 можно запускать независимо. Для оценки нужны модель, сохранённая база и `data/relevance.csv`. Файл `ranking.csv` создаётся заново при каждом запуске оценки.

Пример после определения функции в четвёртом ноутбуке

```python
recommend_movies(
    "Two people fall in love but their families oppose their relationship.",
    top_k=5,
    where={"$and": [{"genre": "drama"}, {"year": {"$gt": 2000}}]},
)
```

[Отчёт по лабораторной работе](docs/report.md)
