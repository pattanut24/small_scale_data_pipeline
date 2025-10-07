from airflow import DAG 
from airflow.operators.bash import BashOperator 
from airflow.operators.python import PythonOperator 
from datetime import datetime
import sys 
from airflow.models.baseoperator import chain_linear

with DAG(
    dag_id='snapshot_pipeline_dag', 
    start_date=datetime(2025, 10, 1),
    schedule=None, 
    catchup=False,
) as dag: 
    snapshot_question = BashOperator(
        task_id="snapshot_question",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt snapshot --select question_snap"
        ),
    )
   
    snapshot_question
    