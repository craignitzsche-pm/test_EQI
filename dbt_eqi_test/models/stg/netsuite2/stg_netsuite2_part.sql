select 
     P_PARTKEY as part_key
    ,P_NAME as part_name
    ,P_BRAND as part_brand
    ,P_TYPE as part_type
    ,P_RETAILPRICE as retail_price
    ,P_COMMENT
    ,'netsuite2' system_code
from {{ source('netsuite2','part')}}