-- Fix for "Table 'countries' already exists" error
-- This script will safely handle the table creation

USE new_schema;

-- Option 1: Drop the table if it exists and recreate it
DROP TABLE IF EXISTS countries;

CREATE TABLE countries (
    country_id VARCHAR(2),
    country_name VARCHAR(100),
    region_id INT
);

-- Verify the table was created
SELECT * FROM new_schema.countries LIMIT 0, 1000;
