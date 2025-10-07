SELECT 
      CDI.TOPICID AS TOPIC_ID 
    , CDI.TOPIC AS TOPIC_TEXT
    , current_localtimestamp() AS updated_dt 
FROM {{ ref('chronic_disease_indicators') }} CDI 