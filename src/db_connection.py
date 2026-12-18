import os
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

#загрузка данных из .env
load_dotenv()

#параметры подключения
DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")

#Создание подключения
DATABASE_URL = (
    f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}"
    f"@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

engine = create_engine(DATABASE_URL)

#Проверка подклчюения
def test_connection():
    try:
        with engine.connect() as connection:
            result = connection.execute(text("SELECT version();"))
            print("Подключение успешно")
            print(result.fetchone()[0])
    except Exception as error:
        print("Ошибка подключения")
        print(error)

if __name__ == "__main__":
    test_connection()