CREATE EXTERNAL TABLE sales (
  order_id INT,
  order_date DATE,
  customer_id INT,
  amount DOUBLE,
  region STRING
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
  'separatorChar' = ',',
  'quoteChar' = '"',
  'escapeChar' = '\\'
)
LOCATION 's3://de-sales-data-victor/raw'
TBLPROPERTIES ('skip.header.line.count'='1');


