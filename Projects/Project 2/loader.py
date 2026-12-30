import pandas as pd
import os
import psycopg2
from sqlalchemy import create_engine
from sqlalchemy.engine import URL
import configparser


def get_engine():
    config = configparser.ConfigParser()

    config_path = os.path.join(os.path.dirname(__file__), "config.ini")
    config.read(config_path)
    cred = config["postgresql"]
    url = URL.create(
        "postgresql+psycopg2",
        username=cred["user"],
        password=cred["password"],
        host=cred["host"],
        port=cred["port"],
        database=cred["databasename"],
    )
    return create_engine(url)


def load_files_to_db(data_dir):
    engine = get_engine()
    for file in os.listdir(data_dir):
        if file.endswith(".csv"):
            table_name = os.path.splitext(file)[0]
            print(f"Loading {file} into table {table_name}")
            df = pd.read_csv(os.path.join(data_dir, file))
            df.to_sql(table_name, con=engine, if_exists="append", index=False)
            print(f"Successfully loaded {file}")
    engine.dispose()
