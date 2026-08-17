from pathlib import Path
import json

import pandas as pd


SOURCE_DIR = Path("11_Data/01_Raw_Source_Data")


def profile_dataframe(df: pd.DataFrame, source_name: str) -> None:
    print("\n" + "=" * 100)
    print(f"SOURCE: {source_name}")
    print("=" * 100)

    row_count = len(df)
    column_count = len(df.columns)
    duplicate_count = df.duplicated().sum()

    print(f"Rows:             {row_count:,}")
    print(f"Columns:          {column_count:,}")
    print(f"Duplicate Rows:   {duplicate_count:,}")

    print("\nCOLUMN PROFILE")
    print("-" * 100)

    for column in df.columns:
        series = df[column]

        null_count = series.isna().sum()
        null_percentage = (
            (null_count / row_count) * 100
            if row_count
            else 0
        )

        distinct_count = series.nunique(dropna=True)

        # Detect and profile likely date/time columns.
        is_datetime_column = (
            pd.api.types.is_datetime64_any_dtype(series)
            or any(
                keyword in column.lower()
                for keyword in [
                    "date",
                    "datetime",
                    "timestamp",
                ]
            )
        )

        parsed_series = None

        if is_datetime_column:
            parsed_series = pd.to_datetime(
                series,
                errors="coerce"
            )

            invalid_datetime_count = (
                parsed_series.isna().sum()
                - null_count
            )

        print(f"\nColumn: {column}")
        print(f"  Data Type:       {series.dtype}")
        print(f"  Null Count:      {null_count:,}")
        print(f"  Null %:          {null_percentage:.2f}%")
        print(f"  Distinct Count:  {distinct_count:,}")

        if is_datetime_column:
            print(
                f"  Invalid Dates:   "
                f"{max(invalid_datetime_count, 0):,}"
            )

            valid_dates = parsed_series.dropna()

            if not valid_dates.empty:
                print(f"  Min Date:        {valid_dates.min()}")
                print(f"  Max Date:        {valid_dates.max()}")

        elif pd.api.types.is_numeric_dtype(series):
            print(f"  Min Value:       {series.min()}")
            print(f"  Max Value:       {series.max()}")

        else:
            sample_values = (
                series.dropna()
                .astype(str)
                .unique()[:5]
            )

            print(f"  Sample Values:   {list(sample_values)}")


def load_csv(path: Path) -> pd.DataFrame:
    return pd.read_csv(path)


def load_excel(path: Path) -> None:
    excel = pd.ExcelFile(path)

    for sheet in excel.sheet_names:
        df = pd.read_excel(
            path,
            sheet_name=sheet
        )

        profile_dataframe(
            df,
            f"{path.name} | Sheet: {sheet}"
        )


def load_json(path: Path) -> None:
    with path.open(
        "r",
        encoding="utf-8"
    ) as file:
        data = json.load(file)

    if isinstance(data, list):
        df = pd.json_normalize(data)

    elif isinstance(data, dict):
        df = pd.json_normalize(data)

    else:
        raise ValueError(
            f"Unsupported JSON structure: {path.name}"
        )

    profile_dataframe(
        df,
        path.name
    )


def profile_source(path: Path) -> None:
    extension = path.suffix.lower()

    if extension == ".csv":
        df = load_csv(path)
        profile_dataframe(
            df,
            path.name
        )

    elif extension == ".xlsx":
        load_excel(path)

    elif extension == ".json":
        load_json(path)

    else:
        print(
            f"\nSKIPPED: {path.name} "
            f"(unsupported format)"
        )


def main() -> None:
    if not SOURCE_DIR.exists():
        raise FileNotFoundError(
            f"Source directory not found: {SOURCE_DIR}"
        )

    source_files = sorted(
        path
        for path in SOURCE_DIR.iterdir()
        if path.is_file()
    )

    print("=" * 100)
    print("PORT OPERATIONS BI — DATA QUALITY PROFILING")
    print("=" * 100)
    print(f"Source directory: {SOURCE_DIR}")
    print(f"Source files found: {len(source_files)}")

    for source_file in source_files:
        profile_source(source_file)


if __name__ == "__main__":
    main()