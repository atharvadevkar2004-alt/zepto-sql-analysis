drop table if exists zepto;

select * from zepto;


create table zepto(
sku_id INT AUTO_INCREMENT PRIMARY KEY,
Category VARCHAR(100),
name VARCHAR(100) NOT NULL,
mrp NUMERIC(10,2),
discountPercent NUMERIC(10,2),
availableQuantity INT,
discountedSellingPrice NUMERIC(10,2),
weightInGms INT,
outOfStock VARCHAR(100),
quantity INT);

-- Sample Data
select * from zepto;
limit 10;

-- Checking NULL Values 
select * from zepto
WHERE name is NULL
or
Category is NULL
or
mrp is NULL
or
discountPercent is NULL
or
availableQuantity is NULL
or
discountedSellingPrice is NULL
or
weightInGms is NULL
or
outOfStock is NULL
or
quantity is NULL;
