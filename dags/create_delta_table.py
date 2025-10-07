from airflow import DAG 
from airflow.operators.python import PythonOperator 
from datetime import datetime
import duckdb
from deltalake.writer import write_deltalake
import pyarrow as pa
import os
import shutil
import tempfile

def export_to_delta():
    con = duckdb.connect('/opt/airflow/data/warehouse.duckdb')
    
    df = con.execute("SELECT * FROM DEV_SCHEMA.TOPIC").df()
    
    table = pa.Table.from_pandas(df)
    
    with tempfile.TemporaryDirectory() as tmpdir:
        print("Writing Delta table to temporary folder:", tmpdir)
        
        write_deltalake(tmpdir, table, mode="overwrite")
        
        output_path = "/opt/airflow/data/delta_output"
        if os.path.exists(output_path):
            shutil.rmtree(output_path)
        shutil.move(tmpdir, output_path)

with DAG(
    dag_id='create_delta_table', 
    start_date=datetime(2025, 10, 1),
    schedule=None, 
    catchup=False,
) as dag: 
    create_delta_table = PythonOperator(
        task_id="create_delta_table",
        python_callable=export_to_delta
    )
   
    create_delta_table
    