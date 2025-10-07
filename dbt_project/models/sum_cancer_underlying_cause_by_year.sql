{{ config(
        materialized='external',
        location='/opt/airflow/data/sum_cancer_underlying_cause_by_year.parquet',
        format='parquet'
    )
}}

SELECT 
      FCD.START_YEAR AS START_YEAR 
    , FCD.END_YEAR AS END_YEAR 
    , TOPIC.TOPIC_TEXT AS TOPIC
    , QUESTION.QUESTION_TEXT AS QUESTION
    , SUM(FCD.DATA_VALUE) AS AMOUNT
    , current_localtimestamp() AS updated_dt 
FROM {{ ref('fact_chronic_disease')}} FCD 
LEFT JOIN {{ ref('question')}} QUESTION
    ON FCD.QUESTION_ID = QUESTION.QUESTION_ID
LEFT JOIN {{ ref('topic')}} TOPIC
    ON FCD.TOPIC_ID = TOPIC.TOPIC_ID
WHERE FCD.DATA_SOURCE = 'US Cancer DVT'
    AND FCD.DATA_VALUE_UNIT = 'Number'
    AND QUESTION.QUESTION_TEXT LIKE '%underlying cause%'
    AND TOPIC.TOPIC_TEXT = 'Cancer'
GROUP BY 
      FCD.START_YEAR
    , FCD.END_YEAR
    , TOPIC.TOPIC_TEXT
    , QUESTION.QUESTION_TEXT