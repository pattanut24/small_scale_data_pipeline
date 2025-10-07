SELECT DISTINCT 
      STRAT_ID AS STRAT_ID 
    , STRAT_CATEGORY AS STRAT_CATEGORY
    , STRAT_DESC AS STRAT_DESC
    , current_localtimestamp() AS updated_dt 
FROM (
    SELECT 
          CDI.StratificationID1 AS strat_id
        , CDI.StratificationCategory1 AS strat_category
        , CDI.Stratification1 AS STRAT_DESC
    FROM {{ ref('chronic_disease_indicators') }} CDI
    WHERE CDI.StratificationID1 IS NOT NULL

    UNION 

    SELECT 
          CDI.StratificationID2 AS strat_id
        , CDI.StratificationCategory2 AS strat_category
        , CDI.Stratification2 AS STRAT_DESC
    FROM {{ ref('chronic_disease_indicators') }} CDI
    WHERE CDI.StratificationID2 IS NOT NULL

    UNION 

    SELECT 
          CDI.StratificationID3 AS strat_id
        , CDI.StratificationCategory3 AS strat_category
        , CDI.Stratification3 AS STRAT_DESC
    FROM {{ ref('chronic_disease_indicators') }} CDI
    WHERE CDI.StratificationID3 IS NOT NULL
)