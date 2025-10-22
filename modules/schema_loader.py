# tools/schema_loader.py
import os
import json
from collections import defaultdict
from typing import Dict, Iterable, Tuple

__all__ = ["full", "full_for_db"]  # 필요시 외부에서 import *

# ---- 내부 유틸 ----
def _load_tables_json(tables_json_path: str):
    with open(tables_json_path, "r", encoding="utf-8") as f:
        return json.load(f)

def _iter_foreign_keys(db) -> Iterable[Tuple[str, str, str, str]]:
    """
    yields (src_table, src_col, dst_table, dst_col)
    Spider 표준(2원소: [src_cidx, dst_cidx])과 4원소 변형 모두 지원
    """
    tnames = db.get("table_names_original") or db["table_names"]
    cols   = db.get("column_names_original") or db["column_names"]
    for fk in db.get("foreign_keys", []):
        if len(fk) == 2:
            src_cidx, dst_cidx = fk
            src_tid, src_col = cols[src_cidx]
            dst_tid, dst_col = cols[dst_cidx]
            if src_tid >= 0 and dst_tid >= 0:
                yield (tnames[src_tid], src_col, tnames[dst_tid], dst_col)
        elif len(fk) == 4:
            src_tid, src_cidx, dst_tid, dst_cidx = fk
            _, src_col = cols[src_cidx]
            _, dst_col = cols[dst_cidx]
            yield (tnames[src_tid], src_col, tnames[dst_tid], dst_col)

def _build_full_schema_string(db) -> str:
    """
    프루닝 없이 모든 핵심 정보(테이블/컬럼/타입/PK/FK)를
    프롬프트 친화적 문자열로 직렬화.
    - *_original 우선 사용 (실행 호환성 ↑)
    - column_types, PK, FK 포함
    - 테이블별 1줄: Table(col1[type]{PK}, col2[type], ...)
    - FK는 줄바꿈 리스트로 명시
    """
    tnames = db.get("table_names_original") or db["table_names"]
    cols   = db.get("column_names_original") or db["column_names"]
    ctypes = db.get("column_types", [])
    pks    = set(db.get("primary_keys", []))

    by_t = defaultdict(list)
    for idx, (tid, col) in enumerate(cols):
        if tid < 0:  # 0번째는 '*' dummy
            continue
        typ  = ctypes[idx] if idx < len(ctypes) else "text"
        mark = " {PK}" if idx in pks else ""
        by_t[tnames[tid]].append(f"{col}[{typ}]{mark}")

    table_lines = [f"{t}({', '.join(by_t.get(t, []))})" for t in tnames]
    tables_part = "Tables:\n- " + "\n- ".join(table_lines)

    fk_lines = [f"{a}.{b} -> {c}.{d}" for (a, b, c, d) in _iter_foreign_keys(db)]
    fks_part = f"ForeignKeys:\n- " + "\n- ".join(fk_lines) if fk_lines else ""

    return tables_part if not fks_part else tables_part + "\n" + fks_part

# ---- 공개 API ----
def full(base_dir: str) -> Dict[str, str]:
    """
    base_dir/spider_data/tables.json 을 읽어
    {db_id: full_schema_string} 맵을 리턴.
    """
    spider_dir = os.path.join(base_dir, "spider_data")
    tables_json_path = os.path.join(spider_dir, "tables.json")
    data = _load_tables_json(tables_json_path)
    return {db["db_id"]: _build_full_schema_string(db) for db in data}

def full_for_db(base_dir: str, db_id: str) -> str:
    """
    특정 db_id에 대한 full 스키마 문자열만 리턴.
    """
    spider_dir = os.path.join(base_dir, "spider_data")
    tables_json_path = os.path.join(spider_dir, "tables.json")
    data = _load_tables_json(tables_json_path)
    for db in data:
        if db.get("db_id") == db_id:
            return _build_full_schema_string(db)
    return ""
