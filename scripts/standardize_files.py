r"""
Copia las bases descargadas a data/standard/ con nombres uniformes.

El INDEC no usó nombres consistentes dentro de los zips (mayúsculas,
subcarpetas, "individual" vs "personas", doble extensión). Este script
identifica cada archivo y lo copia con un nombre estándar, sin modificar
los originales en data/raw/.

Uso (desde la carpeta del proyecto):
    .venv\Scripts\python scripts\standardize_files.py
"""
import shutil
from pathlib import Path

RAW_DIR = Path("data/raw")
STD_DIR = Path("data/standard")


def classify(filename):
    """Devuelve 'individual', 'hogar' o None según el nombre del archivo."""
    name = filename.lower()
    if "hogar" in name:
        return "hogar"
    if "individual" in name or "personas" in name:
        return "individual"
    return None


def main():
    problems = []
    processed = 0

    for quarter_dir in sorted(RAW_DIR.glob("*_T*")):
        found = {"individual": [], "hogar": []}

        # rglob busca en la carpeta y en todas sus subcarpetas
        for f in quarter_dir.rglob("*"):
            if f.is_file() and ".txt" in f.name.lower():
                kind = classify(f.name)
                if kind:
                    found[kind].append(f)

        # Cada trimestre tiene que tener exactamente un archivo de cada tipo
        for kind, files in found.items():
            if len(files) != 1:
                problems.append(f"{quarter_dir.name} {kind}: {len(files)} archivos")
                continue
            dest = STD_DIR / kind / f"eph_{kind}_{quarter_dir.name}.txt"
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(files[0], dest)

        processed += 1

    print(f"Trimestres procesados: {processed}")
    print("Problemas:", problems or "ninguno")


if __name__ == "__main__":
    main()