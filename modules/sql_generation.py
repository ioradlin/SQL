# processing/sql_generation.py

from models.models import SQLSpecialistAPI

def run_sql_generation_and_selection(nl_query: str, schema_info: dict) -> str:
    """
    3. 다중 후보 생성 (Multi-Candidate Generation)
    4. 수정 및 선택 (Correction & Selection)
    """
    sql_model = SQLSpecialistAPI()
    
    # 3. 다중 후보 생성
    generation_prompt = (
        f"Generate multiple SQL candidates for: '{nl_query}' "
        f"using schema: {schema_info['relevant_schema']} and linked elements: {schema_info['linked_elements']}"
    )
    query_candidates = sql_model.call_sql_generation(generation_prompt)
    print(f"  -> Generated Candidates ({len(query_candidates)}): {query_candidates}")
    
    # 4. 수정 및 선택
    selection_context = f"Original Query: {nl_query}, Schema: {schema_info['relevant_schema']}"
    final_sql = sql_model.call_correction_and_selection(query_candidates, selection_context)
    
    return final_sql