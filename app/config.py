import mysql.connector

def get_db():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="",
        database="taniku"
    )

OPENWEATHER_API_KEY ="3811c3dc53512814bceb30aeb5be9a2c"