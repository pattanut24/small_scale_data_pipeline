from airflow import DAG 
from airflow.operators.bash import BashOperator 
from airflow.operators.python import PythonOperator 
from datetime import datetime
import sys 
from airflow.models.baseoperator import chain_linear

with DAG(
    dag_id='generate_data_lineage_dags', 
    start_date=datetime(2025, 10, 1),
    schedule=None, 
    catchup=False,
) as dag: 
    generate_data_lineage = BashOperator(
        task_id="generate_data_lineage_task",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt docs generate"
        ),
    )
   
    generate_data_lineage
    