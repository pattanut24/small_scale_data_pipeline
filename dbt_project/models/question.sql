SELECT DISTINCT
      CDI.QUESTIONID AS QUESTION_ID 
    , CDI.QUESTION AS QUESTION_TEXT
    , current_localtimestamp() AS updated_dt 
FROM {{ ref('chronic_disease_indicators') }} CDI 