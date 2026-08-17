import os

import psycopg
from dotenv import load_dotenv


load_dotenv()


def test_postgres_connection():
    conn = psycopg.connect(
        host=os.getenv("DB_HOST"),
        port=os.getenv("DB_PORT"),
        dbname=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD") or None,
    )

    with conn.cursor() as cur:
        cur.execute("SELECT current_database(), current_user;")
        database, user = cur.fetchone()

    conn.close()

    assert database == "port_operations_bi"
    assert user == "sandeepreddy"
