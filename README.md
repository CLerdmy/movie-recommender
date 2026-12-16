# Рекомендатель для фильмов

Лабораторная работа по курсу «Современный информационный поиск». Поиск по английским описаниям с помощью multilingual-e5-small и локальной ChromaDB.

## Запуск в VS Code

Откройте проект в Dev Container и выберите ядро Python контейнера. Для офлайн-запуска нужны локальные файлы, исключённые из Git.

- [Wikipedia Movies](https://huggingface.co/datasets/Coder-Dragon/wikipedia-movies/blob/main/plots.csv) — `data/plots.csv`.
- [Модель E5](https://huggingface.co/intfloat/multilingual-e5-small/tree/614241f622f53c4eeff9890bdc4f31cfecc418b3) — файлы `config.json`, `tokenizer.json`, `model.safetensors` в `models/multilingual-e5-small/`.

1. Выполните [основной ноутбук](notebooks/movie_recommender.ipynb) по порядку. Он выбирает 3000 описаний от 150 слов в пределах 512 токенов, создаёт векторы на CPU или открывает проверенный кеш `data/evaluation_e5_small.npz`, заполняет коллекцию `movies_e5_150` в `chroma_db/` и проверяет фильтры.
2. Выполните [оценку](notebooks/evaluation.ipynb). Ноутбук сверяет [25 результатов recommend_movies](data/ranking.csv) с [разметкой 48 пар](data/relevance.csv) по теме и ID. Для проверки сохранённой выдачи достаточно этих CSV, pandas и IPython.

Пример после запуска основного ноутбука

```python
recommend_movies(
    "Two people fall in love but their families oppose their relationship.",
    top_k=5,
    where={"$and": [{"genre": "drama"}, {"year": {"$gt": 2000}}]},
)
```

[Отчёт по лабораторной работе](docs/report.md)
