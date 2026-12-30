import sqlite3
from pathlib import Path

# Get project database path
BASE_DIR = Path(__file__).resolve().parent.parent
DB_PATH = BASE_DIR / "data" / "processed" / "telco_churn.db"

# Connect to SQLite database
def get_connection():
    return sqlite3.connect(DB_PATH)