import os
import re
import json
import sqlite3
from tqdm import tqdm

# ===== 경로 설정 =====
BASE_DIR   = r"C:\Users\domir\OneDrive\Desktop\nl2sql"
JSON_PATH  = os.path.join(BASE_DIR, "spider_data", "dev.json")
DB_DIR     = os.path.join(BASE_DIR, "spider_data", "database")

# 예측 SQL (각 줄이 하나의 SQL, dev.json과 같은 순서)
# 줄 포맷: "SQL" 또는 "SQL\tDB_ID" 모두 허용
PRED_PATH  = os.path.join(BASE_DIR, r"linSQL\eval\gpt-4o-mini\full\dev_pred_1022_1401.sql")  # gold로 검증하려면 dev_gold.sql 지정

# ===== 유틸 =====
def read_sql_lines(path):
    with open(path, "r", encoding="utf-8") as f:
        lines = []
        for line in f:
            s = line.strip()
            if not s:
                continue
            if "\t" in s:
                s = s.split("\t", 1)[0].strip()  # "SQL\tDBID" → SQL만
            lines.append(s)
        return lines

def exec_sql(db_path, sql):
    try:
        conn = sqlite3.connect(db_path)
        cur  = conn.cursor()
        cur.execute(sql)
        rows = cur.fetchall()
        conn.close()
        # JSON 친화적으로: 튜플→리스트
        return [list(r) for r in rows], None
    except Exception as e:
        return None, str(e)

def has_order_by(sql: str) -> bool:
    # 매우 단순 감지: ORDER BY가 있으면 결과 순서 유지 비교
    return bool(re.search(r"\border\s+by\b", sql, flags=re.IGNORECASE))

def normalize_rows(rows, *, sort_rows=True):
    """
    결과 비교용 정규화:
    - 튜플/bytes/불리언/부동소수 통일
    - 행 순서가 의미 없으면(sort_rows=True) JSON 문자열을 정렬키로 사용(타입 섞여도 안전)
    """
    def norm_val(v):
        if isinstance(v, float):
            return round(v, 10)          # float 오차 완화
        if isinstance(v, bool):
            return int(v)                # True/False → 1/0
        if isinstance(v, (bytes, bytearray)):
            return v.hex()               # 바이너리 → hex 문자열
        return v

    if rows is None:
        rows = []

    # 튜플 → 리스트, 각 셀 정규화
    nr = [[norm_val(x) for x in (list(r) if not isinstance(r, list) else r)] for r in rows]

    if sort_rows:
        # 타입이 섞여도 비교 가능하도록 JSON 문자열을 정렬 키로 사용
        nr = sorted(
            nr,
            key=lambda row: json.dumps(row, ensure_ascii=False, sort_keys=True, separators=(',', ':'))
        )
    return nr

# ===== 로드 =====
with open(JSON_PATH, "r", encoding="utf-8") as f:
    dev_items = json.load(f)

pred_sqls = read_sql_lines(PRED_PATH)

N = min(len(dev_items), len(pred_sqls))
if len(dev_items) != len(pred_sqls):
    print(f"⚠️ 길이 불일치: dev={len(dev_items)}, pred={len(pred_sqls)} → N={N}로 평가")

# ===== 평가 =====
total = N
ep_ok = 0           # 예측 실행 성공 개수
ex_ok = 0           # 실행 결과 동일 (분모: total)
ex_exec_ok = 0      # 실행 성공 중 결과 동일

first_diff = []     # mismatch/오류 샘플 몇 개
for i in tqdm(range(N), desc="Evaluating (on-the-fly)"):
    item   = dev_items[i]
    db_id  = item["db_id"]
    gold   = item["query"]
    pred   = pred_sqls[i]

    db_path = os.path.join(DB_DIR, db_id, f"{db_id}.sqlite")
    if not os.path.exists(db_path):
        # DB가 없으면 이 항목은 비교 불가 → 스킵(분모 유지하려면 에러로 간주해도 됨)
        if len(first_diff) < 5:
            first_diff.append({"i": i, "db": db_id, "err": f"DB not found: {db_path}"})
        continue

    # gold 실행
    gold_rows, gold_err = exec_sql(db_path, gold)
    if gold_err is not None:
        # gold가 비정상이면 비교 의미가 없음 → 스킵
        if len(first_diff) < 5:
            first_diff.append({"i": i, "db": db_id, "gold_err": gold_err, "gold_sql": gold[:160]})
        continue

    # pred 실행
    pred_rows, pred_err = exec_sql(db_path, pred)
    if pred_err is None:
        ep_ok += 1

        # ORDER BY가 있으면 순서 보존 비교, 없으면 정렬 비교
        sort_rows = not has_order_by(gold) and not has_order_by(pred)
        gn = normalize_rows(gold_rows, sort_rows=sort_rows)
        pn = normalize_rows(pred_rows, sort_rows=sort_rows)

        if gn == pn:
            ex_ok += 1
            ex_exec_ok += 1
        else:
            if len(first_diff) < 5:
                first_diff.append({"i": i, "db": db_id, "mismatch": True,
                                   "gold": gold_rows[:5], "pred": pred_rows[:5]})
    else:
        if len(first_diff) < 5:
            first_diff.append({"i": i, "db": db_id, "pred_err": pred_err, "pred_sql": pred[:160]})

# ===== 집계 =====
if total <= 0:
    print("❌ 유효한 평가 대상이 없습니다.")
else:
    ep = ep_ok / total
    ex = ex_ok / total
    ex_given_exec = (ex_exec_ok / ep_ok) if ep_ok > 0 else 0.0

    print("\n===== Evaluation (On-the-fly EX / EP) =====")
    print(f"Total:                      {total}")
    print(f"EP (executability):         {ep_ok}/{total} = {ep:.3f}")
    print(f"EX (execution accuracy):    {ex_ok}/{total} = {ex:.3f}")
    print(f"EX@exec (among executed):   {ex_exec_ok}/{ep_ok if ep_ok else 1} = {ex_given_exec:.3f}")

    if first_diff:
        print("\n--- First few diffs/errors ---")
        for d in first_diff:
            print(d)
