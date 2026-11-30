import os

import duckdb
import pandas as pd

# Asume que tienes .envrc
DB_PATH = os.environ["DB"]


def myquery(sql: str, parametros: list | None = None) -> pd.DataFrame:
    """Ejecuta una consulta SQL y devuelve un DataFrame."""
    with duckdb.connect(DB_PATH, read_only=True) as con:
        return con.execute(sql, parametros or []).df()