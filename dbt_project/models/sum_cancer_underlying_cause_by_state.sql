{{ config(
        materialized='external',
        location='/opt/airflow/data/sum_cancer_underlying_cause_by_state.parquet',
        format='parquet'
    )
}}

SELECT 
      LOCATION.LOCATION_DESC AS STATE
    , TOPIC.TOPIC_TEXT AS TOPIC
    , QUESTION.QUESTION_TEXT AS QUESTION
    , SUM(FCD.DATA_VALUE) AS AMOUNT
    , current_localtimestamp() AS updated_dt 
FROM {{ ref('fact_chronic_disease')}} AS FCD 
LEFT JOIN {{ ref('question')}} AS QUESTION
    ON FCD.QUESTION_ID = QUESTION.QUESTION_ID
LEFT JOIN {{ ref('topic')}} AS TOPIC
    ON FCD.TOPIC_ID = TOPIC.TOPIC_ID
LEFT JOIN {{ ref('location')}} AS LOCATION
    ON FCD.LOCATION_ID = LOCATION.LOCATION_ID
WHERE FCD.DATA_SOURCE = 'US Cancer DVT'
    AND FCD.DATA_VALUE_UNIT = 'Number'
    AND QUESTION.QUESTION_TEXT LIKE '%underlying cause%'
    AND TOPIC.TOPIC_TEXT = 'Cancer'
GROUP BY 
      LOCATION.LOCATION_DESC
    , TOPIC.TOPIC_TEXT
    , QUESTION.QUESTION_TEXT