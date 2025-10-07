from airflow import DAG 
from airflow.operators.bash import BashOperator 
from airflow.operators.python import PythonOperator 
from datetime import datetime
import sys 
from airflow.models.baseoperator import chain_linear

with DAG(
    dag_id='main_pipeline_dag', 
    start_date=datetime(2025, 10, 1),
    schedule=None, 
    catchup=False,
) as dag: 
    ingest_chronic_disease_indicators = BashOperator(
        task_id="ingest_chronic_disease_indicators",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt seed --select chronic_disease_indicators"
        ),
    )
    transform_fact_chronic_disease = BashOperator(
        task_id="transform_fact_chronic_disease",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt run --select fact_chronic_disease "
        ),
    )
    transform_location = BashOperator(
        task_id="transform_location",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt run --select location "
        ),
    )
    transform_question = BashOperator(
        task_id="transform_question",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt run --select question "
        ),
    )
    transform_response = BashOperator(
        task_id="transform_response",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt run --select response "
        ),
    )
    transform_stratification = BashOperator(
        task_id="transform_stratification",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt run --select stratification "
        ),
    )
    transform_topic = BashOperator(
        task_id="transform_topic",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt run --select topic "
        ),
    )
    transform_sum_by_year = BashOperator(
        task_id="transform_sum_by_year",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt run --select sum_cancer_underlying_cause_by_year "
        ),
    )
    transform_sum_by_state = BashOperator(
        task_id="transform_sum_by_state",
        bash_command=(
            "cd /opt/airflow/dbt_project && "
            "dbt run --select sum_cancer_underlying_cause_by_state "
        ),
    )

    ingest_chronic_disease_indicators >> transform_fact_chronic_disease >> transform_location >> transform_question >> transform_response >> transform_stratification >> transform_topic >> transform_sum_by_year >> transform_sum_by_state
    