SELECT 
     topicid AS topic_id 
   , questionid AS question_id 
   , responseid AS response_id 
   , locationid AS location_id 
   , StratificationID1 AS strat1_id 
   , StratificationID2 AS strat2_id 
   , StratificationID3 AS strat3_id 
   , datavalue AS data_value
   , datavaluealt AS data_value_alt 
   , lowconfidencelimit AS low_confidence_limit 
   , highconfidencelimit AS high_confidence_limit 
   , datavalueunit AS data_value_unit 
   , datavaluetype AS data_value_type 
   , datasource AS data_source
   , yearstart AS start_year 
   , yearend AS end_year
   , current_localtimestamp() AS updated_dt  
FROM {{ ref('chronic_disease_indicators') }}
WHERE data_value IS NOT NULL