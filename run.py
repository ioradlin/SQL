import sqlite3
import os

# linSQL/run.py에서 spider_data 폴더로 접근
db_path = os.path.join("..", "spider_data", "database", "academic", "academic.sqlite")

print("DB path:", os.path.abspath(db_path))

conn = sqlite3.connect(db_path)
cur = conn.cursor()

# 테이블 목록 확인
cur.execute("SELECT name FROM sqlite_master WHERE type='table';")
print("tables:", cur.fetchall())

conn.close()

# # run_inference.py

# #from modules.executor import FeatherSQLExecutor

# if __name__ == "__main__":
#     from datasets import load_dataset

#     dataset = load_dataset("xlangai/spider2-lite")
#     print(dataset)

#     import sqlite3

#     db_path = "database/concert_singer/concert_singer.sqlite"
#     conn = sqlite3.connect(db_path)

#     # 테이블 목록 보기
#     cursor = conn.cursor()
#     cursor.execute("SELECT name FROM sqlite_master WHERE type='table';")
#     print(cursor.fetchall())

#     # 실제 데이터 보기
#     cursor.execute("SELECT * FROM singer LIMIT 5;")
#     print(cursor.fetchall())
#     conn.close()

#     # executor = FeatherSQLExecutor()
    
#     # # 예시 자연어 질의
#     # user_query = "What are the names of employees in the Sales department?"
    
#     # generated_sql = executor.execute(user_query)
    
#     # print("\n===================================")
#     # print(f"User Query: {user_query}")
#     # print(f"Final SQL:  {generated_sql}")
#     # print("===================================")