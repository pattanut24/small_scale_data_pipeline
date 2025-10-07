# small_scale_data_pipeline

## Prerequisites

Before running this project, make sure you have the following installed on your system:

### 1. Python
- **Recommended version:** 3.10+
  
### 2. Docker
  - **Windows / macOS:** Download from [Docker Desktop](https://www.docker.com/products/docker-desktop/)

## Setup Instructions 

### 1. Clone the Repository
```bash
git clone https://github.com/pattanut24/small_scale_data_pipeline.git
cd small_scale_data_pipeline
```

### 2. Start Airflow with Docker Compose 
```bash
docker-compose up -d
```
**Airflow Web UI:** [http://localhost:8080](http://localhost:8080)

Default credentials: 
```
Username: airflow
Password: airflow
```

## Dag Overview
### 1. `main_pipeline_dag`
The **Main Pipeline DAG** orchestrates the core data processing workflow:

- **Purpose:**  
  Ingest raw CSV data, perform necessary transformations, and produce aggregated table.

- **Workflow:**
  1. **Data Ingestion:** Load CSV files from the `dbt_projects/seeds/` directory into `DEV_SCHEMA.CHRONIC_DISEASE_INDICATORS` table.
  2. **Data Transformation:** Apply DBT models to transform `DEV_SCHEMA.CHRONIC_DISEASE_INDICATORS` table into `DEV_SCHEMA.FACT_CHRONIC_DISEASE`, `DEV_SCHEMA.LOCATION`, `DEV_SCHEMA.TOPIC`, `DEV_SCHEMA.QUETION`, `DEV_SCHEMA.RESPONSE`, `DEV_SCHEMA.STRATIFICATION` tables.
  3. **Aggregation:** Apply DBT models to aggregate `DEV_SCHEMA.SUM_CANCER_UNDERLYING_CAUSE_BY_STATE`, `DEV_SCHEMA.SUM_CANCER_UNDERLYING_CAUSE_BY_YEAR` tables.
     - Aggregated tables are stored in **Parquet format** within the `data` directory.

### 2. `snapshot_pipeline_dag`
The **Snapshot Pipeline DAG** is responsible for maintaining **historical snapshots** of tables to support Slowly Changing Dimensions (SCD)

- **Workflow:**
  1. **Snapshot Creation:** Identify records that have changed in the `DEV_SCHEMA.QUESTION` table.
  2. **Update Timestamps:** Set the `UPDATED_DT` column to the current timestamp for modified or new records.
  3. **Persist Snapshots:** Store updated records in the `DEV_SCHEMA.QUESION_SNAP` table while preserving historical versions of unchanged records.

### 3. `generate_data_lineage_dag`
The **Generate Data Lineage DAG** automates the creation and serving of **DBT data lineage documentation**.

- **Workflow:**
  1. **Documentation Generation:** Run DBT commands to build and compile the latest project documentation.
  2. **Serve via Web UI:** Host the documentation on the built-in DBT docs server, accessible at [http://localhost:8081](http://localhost:8081).
 
### 4. `create_delta_table`
The **Create Delta Table DAG** automates the conversion of the `DEV_SCHEMA.TOPIC` table into a **Delta file**, enabling compatibility with multiple **Open Table Formats**.

- **Workflow:**
  1. **Source Table Selection:** Read data from the `DEV_SCHEMA.TOPIC` table.
  2. **Delta Table Creation:** Write the data into a Delta file located in `data/delta_output`.

## ER diagram
![ER Diagram](image/ER_diagram.drawio.png)
