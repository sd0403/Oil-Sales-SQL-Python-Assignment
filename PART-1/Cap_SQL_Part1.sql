 use oil_sales_db;

#select count(*) from oil_sales_raw;
#select * from oil_sales_raw
#limit 10;

#alter table oil_Sales_raw
#add column sales_date date

#select * from oil_sales_raw
#limit 10;


-- SELECT
--     year,
--     month,
--     STR_TO_DATE(
--         CONCAT(year, '-', LPAD(month, 2, '0'), '-01'),
--         '%Y-%m-%d'
--     ) AS calculated_date
-- FROM oil_sales_raw
-- LIMIT 20;

-- update oil_sales_raw
-- set sales_date = STR_TO_DATE(
--         CONCAT(year, '-', LPAD(month, 2, '0'), '-01'),
--         '%Y-%m-%d'
--     );
-- select 
-- 	year,
--     month,
--    sales_date
--    from oil_sales_raw
--    limit 20;
   
-- select count(*) as missing_dates
-- 	from oil_sales_raw
--     where sales_date is null
--     limit 20;

 select * from oil_sales_raw
 limit 10;

-- create table products(
-- 		product_id int auto_increment primary key,
--         sku varchar(255) not null,
--         brand varchar(100),
--         class varchar(100),
--         size float(10),
--         manufacturer varchar(100)
-- 	);
   
-- create table sales(
-- 		sales_id int auto_increment primary key,
--         product_id int not null,
--         city varchar(100),
--         store_name varchar(200),
--         price_bracket varchar(50),
--         sales_date date,
--         value_sales decimal(12,2),
--         volume_sales decimal(12,2),
--         average_price decimal(12,2),
--         
-- 		constraint fk_sales_product
--         foreign key (product_id)
--         references products (product_id)
-- 	);

-- insert into sales(
-- 	product_id,
--     store_name,
--     city,
--     sales_date,
--     value_sales
-- )
-- values(	
-- 	99999,
--     "HM No  86781  GS-CENTER-RIYADH MAIN RD  RIYADH",
-- 	'RIYADH',
--     '24-03-01',
--     100.00
-- );


