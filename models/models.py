# models.py

import os
from openai import OpenAI
from models.prompts import *
from dotenv import load_dotenv

# linSQL 폴더 기준으로 .env 경로 지정
# models/ 안에서 실행되므로 ../ 로 한 단계 올라감
load_dotenv(dotenv_path=os.path.join(os.path.dirname(__file__), "..", ".env"))

class GPT:
    """GPT 모델 인터페이스"""
    def __init__(self, model_name: str = "gpt-4o-mini",
                 temperature: float = 0.7, top_p: float = 0.9,
                 max_tokens: int = 1024):
        self.model_name = model_name
        self.temperature = temperature
        self.top_p = top_p
        self.max_tokens = max_tokens
        self.client = OpenAI(api_key=os.getenv("OPENAI_API_KEY"))
        self.n_error = 0

    def infer(self, item: dict) -> dict:
        """
        item 예시:
        {
            "db_id": "concert_singer",
            "question": "How many singers do we have?",
            "schema": "table, columns 등",  # 선택적
        }
        """
        prompt = sql_general(item)

        try:
            response = self.client.chat.completions.create(
                model=self.model_name,
                messages=[
                    {"role": "system", "content": "You are a helpful SQL expert."},
                    {"role": "user", "content": prompt}
                ],
                temperature=self.temperature,
                top_p=self.top_p,
                max_tokens=self.max_tokens,
            )

            sql = response.choices[0].message.content.strip()

            return {
                "db_id": item.get("db_id"),
                "question": item.get("question"),
                "prompt": prompt,
                "generated_sql": sql,
                "success": True
            }

        except Exception as e:
            self.n_error += 1
            return {
                "db_id": item.get("db_id"),
                "question": item.get("question"),
                "prompt": prompt,
                "error": str(e),
                "success": False
            }
        



# class ChatModelAPI:
#     """일반 목적의 추론 (스키마 가지치기/연결) 담당 모델 인터페이스"""
#     def call_reasoning(self, prompt: str) -> dict:
#         """
#         실제로는 API 통신 로직이 들어갑니다.
#         """
#         print(f"[ChatModel] Reasoning Prompt sent. Endpoint: {CHAT_MODEL_ENDPOINT}")
#         # 더미 출력: 가지치기된 스키마 정보
#         if "prune" in prompt:
#             return {"relevant_schema": ["employees", "departments"]}
#         # 더미 출력: 연결 정보
#         elif "link" in prompt:
#             return {"linked_elements": ["employees.name", "departments.department_name"]}
#         return {}

# class SQLSpecialistAPI:
#     """SQL 생성 및 정제 담당 모델 인터페이스"""
#     def call_sql_generation(self, prompt: str) -> list[str]:
#         """
#         실제로는 API 통신 로직이 들어갑니다. 다중 후보를 생성합니다.
#         """
#         print(f"[SQLModel] Generation Prompt sent. Endpoint: {SQL_MODEL_ENDPOINT}")
#         # 더미 출력: 여러 SQL 후보
#         return [
#             "SELECT T1.name FROM employees AS T1 JOIN departments AS T2 ON T1.department_id = T2.department_id WHERE T2.department_name = 'Sales'",
#             "SELECT name, department_name FROM employees WHERE department_name = 'Sales'", # 잘못된 쿼리 예시
#             "SELECT T1.name FROM employees AS T1 JOIN departments AS T2 ON T1.department_id = T2.department_id WHERE T2.department_name LIKE 'Sales%'"
#         ]

#     def call_correction_and_selection(self, query_candidates: list[str], context: str) -> str:
#         """
#         SQL 후보들을 평가하고 가장 좋은 하나를 선택합니다.
#         """
#         print("[SQLModel] Selecting the best query...")
#         # 더미 출력: 가장 긴(가장 복잡하고 정확할 가능성이 높은) 쿼리 선택 가정
#         best_query = max(query_candidates, key=len)
#         return best_query