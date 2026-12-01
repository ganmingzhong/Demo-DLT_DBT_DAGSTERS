SELECT DISTINCT
         NULLIF(NULLIF(TRIM(supplier_id::TEXT), '-'), '')::NUMERIC::INTEGER AS supplier_id,
         TRIM(supplier::TEXT) AS supplier_name,
         TRIM(supplier_country::TEXT) AS supplier_country
     FROM {{ source('bronze', 'bronze_suppliers') }}
     WHERE NULLIF(NULLIF(TRIM(supplier_id::TEXT), '-'), '') IS NOT NULL