FROM apache/airflow:2.9.3
RUN pip install --upgrade pip
USER airflow 
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt