{% snapshot question_snap %}

{{
    config (
        target_schema='DEV_SCHEMA',
        unique_key='question_id', 
        strategy='timestamp', 
        updated_at='updated_dt',
    )
}}

select * 
from {{ ref('question') }}

{% endsnapshot %}