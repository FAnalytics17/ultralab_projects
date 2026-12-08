CREATE VIEW ultralab_stockfile_v2 AS

SELECT 
	ul.category,
    UPPER(TRIM(ul.product_id)) AS product_id,
    ul.description,
    ul.stock_mgt,
    ul.lot_mgt,
    ul.serial_mgt,
    COALESCE (rhl.reagent_subset, ul.reagent_subset) AS reagent_subset,
    ul.hazard_id,
    COALESCE (rhl.storage_condition, ul.storage_condition) AS storage_condition
    
FROM product_classification AS ul

LEFT JOIN (
		SELECT 
				UPPER(TRIM(item_code)) AS item_code,
				MAX(CASE WHEN reagent_subset IS NOT NULL
						  AND LOWER(reagent_subset) <> 'unclassified'
						 THEN reagent_subset END)     AS reagent_subset,
				MAX(CASE WHEN storage_condition IS NOT NULL
						  AND LOWER(storage_condition) <> 'unclassified'
						 THEN storage_condition END)  AS storage_condition
    FROM rhl_classifications
    GROUP BY UPPER(TRIM(item_code))
) AS rhl

ON rhl.item_code = UPPER(TRIM(ul.product_id))
    
-- WHERE UL.reagent_subset IS NOT NULL;
        
	
