SELECT DISTINCT 
      CDI.RESPONSEID AS RESPONSE_ID 
    , CDI.RESPONSE AS RESPONSE_TEXT
    , current_localtimestamp() AS updated_dt 
FROM {{ ref('chronic_disease_indicators') }} CDI 