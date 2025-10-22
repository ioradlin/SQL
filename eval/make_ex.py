import json
import sqlite3
import os
from tqdm import tqdm

# 경로 설정
base_dir = r"C:\Users\domir\OneDrive\Desktop\nl2sql"
json_path = os.path.join(base_dir, "spider_data", "dev.json")
db_dir = os.path.join(base_dir, "spider_data","database")  # Spider 원본은 'database' 폴더
output_path = os.path.join(base_dir, "linSQL\eval", "dev_gold_exec_results.json")

# JSON 로드
with open(json_path, "r", encoding="utf-8") as f:
    data = json.load(f)

results = []
n_e=0

for item in tqdm(data, desc="Executing gold SQL"):
    db_id = item["db_id"]
    sql = item["query"]
    db_path = os.path.join(db_dir, db_id, f"{db_id}.sqlite")

    entry = {
        "db_id": db_id,
        "query": sql,
        "result": None,
        "error": None
    }

    if not os.path.exists(db_path):
        entry["error"] = f"DB not found: {db_path}"
        results.append(entry)
        n_e+=1
        continue

    try:
        conn = sqlite3.connect(db_path)
        cursor = conn.cursor()
        cursor.execute(sql)
        rows = cursor.fetchall()
        entry["result"] = rows
        conn.close()
    except Exception as e:
        entry["error"] = str(e)

    results.append(entry)

# 결과 저장
with open(output_path, "w", encoding="utf-8") as f:
    json.dump(results, f, ensure_ascii=False, indent=2)

print(f"✅ Done! Results saved to: {output_path}")
print(f"Errors encountered: {n_e}")
