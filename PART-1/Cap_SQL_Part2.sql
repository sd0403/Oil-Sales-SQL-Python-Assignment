use oil_sales_db;

-- (a) select * from sales where city in ('Jazan','Riyadh', 'Taif');

-- (a) select * from sales where city not in ('Jazan','Riyadh', 'Taif');

-- (b) select * from sales 
-- where sales_date between '2022-01-01' and '2022-12-01';

-- (c) select * from sales
-- order by average_price
-- limit 50;

-- (d) select * from sales
-- order by average_price desc
-- limit 75;

-- (e) select
--     p.product_id,
--     p.sku,
--     p.brand,
--     p.class,
--     p.size,
--     p.manufacturer
-- from products p
-- where not exists
-- (
--     select 1
--     from sales s
--     where s.product_id = p.product_id
-- );

-- (f) select *
-- from products
-- where manufacturer like '%industries';

