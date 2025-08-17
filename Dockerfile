# 1. Базовый образ Python
FROM python:3.12-slim

# 2. Устанавливаем системные зависимости (если нужны)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 3. Создаём рабочую директорию внутри контейнера
WORKDIR /app

# 4. Копируем файлы зависимостей
COPY requirements.txt .

# 5. Устанавливаем Python-зависимости
RUN python -m pip install --upgrade pip
RUN pip install --no-cache-dir -r requirements.txt

# 6. Копируем весь проект в контейнер
COPY . .

# 7. Указываем порт, который контейнер будет слушать
EXPOSE 5000

# 8. Команда запуска приложения
# Если у тебя Flask, можно так:
CMD ["python", "app.py"]
