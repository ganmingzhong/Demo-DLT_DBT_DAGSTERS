SELECT
         supplier_id,
         supplier_name,
         supplier_country
     FROM {{ ref('slv_suppliers') }}