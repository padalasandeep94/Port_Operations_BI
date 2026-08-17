from pathlib import Path
import json

import pandas as pd


SOURCE_DIR = Path("11_Data/01_Raw_Source_Data")


def profile_csv(path: Path) -> None:
    df = pd.read_csv(path)

    print(f"\nSOURCE: {path.name}")
    print(f"FORMAT: CSV")
    print(f"ROWS: {len(df):,}")
    print(f"COLUMNS: {len(df.columns)}")

    print("\nCOLUMN STRUCTURE:")
    for column in df.columns:
        print(f"  - {column}")


def profile_excel(path: Path) -> None:
    excel = pd.ExcelFile(path)

    print(f"\nSOURCE: {path.name}")
    print(f"FORMAT: Excel")
    print(f"SHEETS: {excel.sheet_names}")

    for sheet in excel.sheet_names:
        df = pd.read_excel(path, sheet_name=sheet)

        print(f"\nSHEET: {sheet}")
        print(f"ROWS: {len(df):,}")
        print(f"COLUMNS: {len(df.columns)}")

        print("COLUMN STRUCTURE:")
        for column in df.columns:
            print(f"  - {column}")


def profile_json(path: Path) -> None:
    with path.open("r", encoding="utf-8") as file:
        data = json.load(file)

    print(f"\nSOURCE: {path.name}")
    print(f"FORMAT: JSON")
    print(f"ROOT TYPE: {type(data).__name__}")

    if isinstance(data, list):
        print(f"RECORDS: {len(data):,}")

        if data and isinstance(data[0], dict):
            print("COLUMN STRUCTURE:")
            for column in data[0].keys():
                print(f"  - {column}")

    elif isinstance(data, dict):
        print("TOP-LEVEL KEYS:")
        for key in data.keys():
            print(f"  - {key}")


def profile_source(path: Path) -> None:
    extension = path.suffix.lower()

    if extension == ".csv":
        profile_csv(path)

    elif extension == ".xlsx":
        profile_excel(path)

    elif extension == ".json":
        profile_json(path)

    else:
        print(f"\nSKIPPED: {path.name} — unsupported format")


def main() -> None:
    if not SOURCE_DIR.exists():
        raise FileNotFoundError(
            f"Source directory not found: {SOURCE_DIR}"
        )

    source_files = sorted(
        path for path in SOURCE_DIR.iterdir()
        if path.is_file()
    )

    print("=" * 80)
    print("PORT OPERATIONS BI — SOURCE PROFILING")
    print("=" * 80)
    print(f"Source directory: {SOURCE_DIR}")
    print(f"Source files found: {len(source_files)}")

    for source_file in source_files:
        profile_source(source_file)


if __name__ == "__main__":
    main()