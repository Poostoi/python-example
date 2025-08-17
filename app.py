import os
import time
import logging
import datetime
from flask import Flask

app = Flask(__name__)

# Настройка логгера
logging.basicConfig(filename='app.log', level=logging.INFO, format='%(asctime)s - %(message)s')
@app.route("/")
def main():
    return """<a href = "/time">Click</a>"""
@app.route("/time")
def calculate():
    current_time = datetime.datetime.now()
    # Записываем время выполнения в лог-файл
    logging.info(current_time)
    # Выводим время выполнения
    print(current_time)
    return f""" <h1>{current_time}</h1>
<a href = "/">Back</a>"""

if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))
    app.run(host='0.0.0.0', port=port)
