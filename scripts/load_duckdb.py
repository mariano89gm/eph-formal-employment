r"""
Ejecuta el SQL de carga y crea la base data/eph.duckdb.

Uso (desde la carpeta del proyecto):
    .venv\Scripts\python scripts\load_duckdb.py
"""
from pathlib import Path

import duckdb

DB_PATH = "data/eph.duckdb"
SQL_FILE = Path("sql/01_load_raw.sql")

con = duckdb.connect(DB_PATH)
con.execute(SQL_FILE.read_text(encoding="utf-8"))

# Control: cantidad de personas por trimestre
check = con.sql("""
    SELECT ANO4, TRIMESTRE, COUNT(*) AS personas
    FROM individual_raw
    GROUP BY ANO4, TRIMESTRE
    ORDER BY ANO4, TRIMESTRE
""").df()

print(check.to_string(index=False))
print(f"\nTotal de registros (individual): {check['personas'].sum():,}")

con.close()