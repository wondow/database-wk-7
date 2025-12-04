Q1

-- 1NF Transformation of ProductDetail
SELECT 
    OrderID,
    CustomerName,
    TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(Products, ',', n), ',', -1)) AS Product
FROM ProductDetail
JOIN (
    SELECT 1 AS n UNION SELECT 2 UNION SELECT 3
) AS numbers
ON n <= 1 + LENGTH(Products) - LENGTH(REPLACE(Products, ',', ''));
Explanation

SUBSTRING_INDEX extracts individual product names.

The numbers table (1, 2, 3) splits up to 3 items.

TRIM() removes leading/trailing spaces.


QN2
-- Create Orders table (no partial dependencies)
CREATE TABLE Orders AS
SELECT DISTINCT
    OrderID,
    CustomerName
FROM OrderDetails;

-- Create OrderItems table (fully depends on composite key)
CREATE TABLE OrderItems AS
SELECT
    OrderID,
    Product,
    Quantity
FROM OrderDetails;

Explanation

CustomerName moves to Orders because it depends only on OrderID.

Each Product with its Quantity stays in OrderItems.

Now all non-key attributes depend on the whole primary key → 2NF achieved
