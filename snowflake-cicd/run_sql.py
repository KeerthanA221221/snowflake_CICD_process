import os
import snowflake.connector

raw = os.environ.get("CHANGED_FILES", "").strip()

# Split, strip whitespace, remove empty lines
changed_files = [f.strip() for f in raw.split("\n") if f.strip()]

if not changed_files:
    print("No SQL changes detected. Nothing to deploy.")
    exit(0)

print("Detected changed SQL files:", changed_files)

conn = snowflake.connector.connect(
    user=os.environ["SF_USERNAME"],
    password=os.environ["SNOWFLAKE_PASSWORD"],
    account=os.environ["SF_ACCOUNT"],
    warehouse=os.environ["SF_WAREHOUSE"],
    database=os.environ["SF_DATABASE"],
    role=os.environ["SF_ROLE"]
)

cursor = conn.cursor()

for file in changed_files:
    if not os.path.exists(file):
        print(f" File not found: {file}")
        continue

    print(f"\n=== Running changed file: {file} ===")
    with open(file, "r") as f:
        sql = f.read()

    for statement in sql.split(";"):
        stmt = statement.strip()
        if stmt:
            cursor.execute(stmt)

cursor.close()
conn.close()

print("\n Only changed SQL files executed successfully.")