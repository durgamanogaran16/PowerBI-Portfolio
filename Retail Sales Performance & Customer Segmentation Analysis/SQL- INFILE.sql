use final_project;

select count(*) FROM `retail_sales_final_4`;
#TRUNCATE retail_sales_final_2;

CREATE TABLE retail_sales_final_3 AS
SELECT *
FROM retail_sales_final_2;


SELECT * FROM retail_sales_final_3;

CREATE TABLE retail_sales_final_6 LIKE retail_sales_final_2;
SELECT * FROM retail_sales_final_6;
SELECT COUNT(*) FROM retail_sales_final_6;

SET GLOBAL LOCAL_INFILE=ON;
LOAD DATA LOCAL INFILE 'D:/New folder (2)/csv_retail_sales_final.csv' INTO TABLE retail_sales_final_6
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;