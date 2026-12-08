SELECT 
			category,
			TRIM(UPPER(product_id)) AS product_id,
			description,
			stock_mgt,
			lot_mgt,
			serial_mgt,
			reagent_subset,
			hazard_id,
			storage_condition

FROM ultrab_stockfile.product_classification;


-- finding duplicates

SELECT 
  
    UPPER(TRIM(product_id)), 
    COUNT(*) 
  FROM ultrab_stockfile.product_classification 
  
  GROUP BY 1 HAVING COUNT(*) > 1
