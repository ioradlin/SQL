# preview_dev_schemas.py
import os
import json
from schema_loader import full  # 기존 schema_loader.py의 full() 사용

# ===== 경로 설정 =====
BASE_DIR = r"C:\Users\domir\OneDrive\Desktop\nl2sql"
DEV_JSON = os.path.join(BASE_DIR, "spider_data", "dev.json")

# ===== 메인 =====
def main():
    # dev.json 로드
    with open(DEV_JSON, "r", encoding="utf-8") as f:
        dev_items = json.load(f)

    # full()로 스키마 맵 생성
    schema_map = full(BASE_DIR)

    # 각 질문별로 스키마 출력
    for i, item in enumerate(dev_items):
        db_id = item["db_id"]
        question = item["question"]
        schema_str = schema_map.get(db_id, "")

        print("=" * 80)
        print(f"[{i}] DB: {db_id}")
        print(f"Q: {question}")

        print("- Schema -")
        print(schema_str[:800], "..." if len(schema_str) > 800 else "")  # 너무 길면 일부만

        # 예시:
        #Tables:
        # - stadium(Stadium_ID[number] {PK}, Location[text], Name[text], Capacity[number], Highest[number], Lowest[number], Average[number])
        # - singer(Singer_ID[number] {PK}, Name[text], Country[text], Song_Name[text], Song_release_year[text], Age[number], Is_male[others])
        # - concert(concert_ID[number] {PK}, concert_Name[text], Theme[text], Stadium_ID[text], Year[text])
        # - singer_in_concert(concert_ID[number] {PK}, Singer_ID[text])
        # ForeignKeys:
        # - concert.Stadium_ID -> stadium.Stadium_ID
        # - singer_in_concert.Singer_ID -> singer.Singer_ID
        # - singer_in_concert.concert_ID -> concert.concert_ID


if __name__ == "__main__":
    main()
