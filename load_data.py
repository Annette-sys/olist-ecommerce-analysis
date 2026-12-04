import glob
import os
import sqlite3
import pandas as pd

DB_PATH = "olist.db"
DATA_GLOB = os.path.join("data", "*.csv")


def load_olist_to_sqlite(db_path: str = DB_PATH, data_glob: str = DATA_GLOB) -> None:
    csv_files = sorted(glob.glob(data_glob))
    if not csv_files:
        raise FileNotFoundError(f"No CSV files matched pattern: {data_glob}")

    conn = sqlite3.connect(db_path)
    try:
        for file_path in csv_files:
            base_name = os.path.basename(file_path).replace(".csv", "")
            table_name = (
                base_name.replace("olist_", "")
                .replace("_dataset", "")
                .strip("_")
            )
            df = pd.read_csv(file_path)
            df.to_sql(table_name, conn, if_exists="replace", index=False)
            print(f"Loaded '{table_name}' <- {os.path.basename(file_path)} ({len(df):,} rows)")
        conn.commit()
    finally:
        conn.close()


if __name__ == "__main__":
    load_olist_to_sqlite()