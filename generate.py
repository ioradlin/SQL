# generate_sql_spider_dev.py
import os
import json
from tqdm import tqdm
from dotenv import load_dotenv
from datetime import datetime
from modules.schema_loader import full

# 프로젝트 내부 모듈
from models.models import GPT
from models.prompts import sql_general
#from tools.schema_loader import build_schema_map

model_name = "gpt-4o-mini"  # 필요시 변경
schema = "full" #없을 땐 ""
date = datetime.now().strftime("%m%d_%H%M")

# ===== 경로 설정 =====
BASE_DIR   = r"C:\Users\domir\OneDrive\Desktop\nl2sql"
JSON_PATH  = os.path.join(BASE_DIR, "spider_data", "dev.json")
DB_DIR     = os.path.join(BASE_DIR, "spider_data", "database")
OUT_DIR    = os.path.join(BASE_DIR, "linSQL", "eval", model_name, schema)
OUT_SQL    = os.path.join(OUT_DIR, f"dev_pred_{date}.sql")   # 결과(SQL\tDB_ID)
OUT_JSONL  = os.path.join(OUT_DIR, f"dev_pred.detail_{date}.jsonl")  # 디버그용

# ===== 준비 =====
os.makedirs(OUT_DIR, exist_ok=True)
load_dotenv(dotenv_path=os.path.join(BASE_DIR, ".env"))  # 루트 .env (OPENAI_API_KEY 등)

# 스키마 맵 빌드 (tables.json 우선 → sqlite PRAGMA 폴백)
#schema_map = build_schema_map(BASE_DIR)

# 모델 준비
gpt = GPT(
    model_name=model_name,  # 필요시 변경
    temperature=0.0,           # 재현/안정 위해 0 추천
    top_p=1.0,
    max_tokens=512
)

# ===== 입력 로드 =====
with open(JSON_PATH, "r", encoding="utf-8") as f:
    dev_items = json.load(f)
# ===== 스키마 로드 =====
if schema == "full":    
    schema_map = full(BASE_DIR)

# ===== 실행 =====
n = len(dev_items)
n_ok = 0
n_err = 0

with open(OUT_SQL, "w", encoding="utf-8") as f_sql, open(OUT_JSONL, "w", encoding="utf-8") as f_log:
    for item in tqdm(dev_items, desc="Generating SQL from dev.json"):
        db_id    = item.get("db_id")
        question = item.get("question")

        # 스키마 문자열(있으면 프롬프트에 포함)
        schema_str = "" #schema_map.get(db_id, "")
        payload = {
            "db_id": db_id,
            "question": question,
        }
        if schema:
            payload["schema"] = schema_map.get(db_id, "")

        # 프롬프트 생성 (prompts.sql_general 사용)
        # 주의: GPT.infer 내부에서도 같은 함수를 호출하므로,
        #       여기서는 payload만 넘겨주면 됨.
        out = gpt.infer(payload)

        # JSONL 로그 저장 (프롬프트/원문/오류 포함)
        f_log.write(json.dumps(out, ensure_ascii=False) + "\n")

        if out.get("success"):
            sql = out["generated_sql"]

            # 모델 응답에 코드펜스/설명문이 섞일 가능성 방어
            # (프롬프트가 "Return only the SQL query."라도 가끔 생김)
            # - 첫 번째 세미콜론까지 또는 첫 줄만 취하는 등 간단 정제
            sql_line = sql.strip()
            # 불필요한 트리플백틱 제거
            if sql_line.startswith("```"):
                sql_line = sql_line.strip("`").strip()
                # ```sql 같은 프리픽스 제거
                if sql_line.lower().startswith("sql"):
                    sql_line = sql_line[3:].strip()

            # 줄 단위 저장: "SQL\tDB_ID" (평가 스크립트 호환)
            sql_line = sql_line.replace("\n", " ").replace("\r", " ").strip()

            f_sql.write(f"{sql_line}\t{db_id}\n")
            n_ok += 1
        else:
            # 실패 시 더미 SQL 남기기(선택)
            err = out.get("error", "unknown error")
            f_sql.write(f"SELECT 1 -- ERROR: {err}\t{db_id}\n")
            n_err += 1

print("\n=== Done ===")
print(f"Total: {n} | Success: {n_ok} | Error: {n_err}")
print(f"Wrote:\n - {OUT_SQL}\n - {OUT_JSONL}")
