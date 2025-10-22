# prompts.py

def sql_general(item: dict) -> str:
    #item: db_id, question, schema, etc.
    """
    NL → SQL 변환용 프롬프트 생성 함수.
    """
    prompt = f"""
You are an expert SQL generator.
Given a natural language question and the database id, generate the SQL query
that correctly answers the question.
    """

    for k in ["db_id", "question", "schema"]:
        if k in item:
            prompt += f"\n{k}: {item[k]}"

    prompt += "\n\nReturn only the SQL query."

    return prompt

# test 
# print(sql_general({
#     "db_id": "academic",
#     "question": "What are the names of employees in the Sales department?",
#     "schema": "Tables: employees(emp_id, name, department_id), departments(department_id, department_name)"}))