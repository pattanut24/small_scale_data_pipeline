SELECT DISTINCT
      CDI.LOCATIONID AS LOCATION_ID 
    , CDI.LOCATIONABBR AS LOCATION_ABBR
    , CDI.LOCATIONDESC AS LOCATION_DESC
    , current_localtimestamp() AS updated_dt 
FROM {{ ref('chronic_disease_indicators') }} CDI 