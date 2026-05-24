show tables;

SELECT * 
FROM production_productinventory
LIMIT 10;


-- ============================================
-- Database Exploration
-- ============================================

SELECT *
FROM production_product
LIMIT 10;

-- ============================================
-- Inventory Table Preview
-- ============================================


SELECT 
    p.ProductID,
    p.Name AS ProductName,
    p.StandardCost,
    p.ListPrice,
    i.LocationID,
    i.Quantity,
    (i.Quantity * p.StandardCost) AS InventoryCostValue,
    (i.Quantity * p.ListPrice) AS PotentialSalesValue
FROM production_product p
JOIN production_productinventory i
    ON p.ProductID = i.ProductID
WHERE p.StandardCost > 0
AND p.ListPrice > 0
LIMIT 20;


-- ============================================
-- Product Table Preview
-- ============================================


SELECT 
    ROUND(SUM(i.Quantity * p.StandardCost),2) AS TotalInventoryCost,
    ROUND(SUM(i.Quantity * p.ListPrice),2) AS TotalPotentialSalesValue
FROM production_product p
JOIN production_productinventory i
    ON p.ProductID = i.ProductID
WHERE p.StandardCost > 0
AND p.ListPrice > 0;


-- ============================================
-- Inventory Valuation Analysis
-- ============================================


SELECT 
    p.ProductID,
    p.Name AS ProductName,
    ROUND(SUM(i.Quantity * p.StandardCost),2) AS TotalInventoryValue,
    ROUND(SUM(i.Quantity),0) AS TotalQuantity
FROM production_product p
JOIN production_productinventory i
    ON p.ProductID = i.ProductID
WHERE p.StandardCost > 0
AND p.ListPrice > 0
GROUP BY p.ProductID, p.Name
ORDER BY TotalInventoryValue DESC
LIMIT 15;


-- ============================================
-- Total Inventory Financial Value
-- ============================================


SELECT 
    p.ProductID,
    p.Name AS ProductName,
    ROUND(SUM(i.Quantity * p.StandardCost),2) AS TotalInventoryValue,
    
    CASE
        WHEN SUM(i.Quantity * p.StandardCost) >= 500000 THEN 'Critical Risk'
        WHEN SUM(i.Quantity * p.StandardCost) >= 250000 THEN 'High Risk'
        WHEN SUM(i.Quantity * p.StandardCost) >= 100000 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS RiskLevel

FROM production_product p
JOIN production_productinventory i
    ON p.ProductID = i.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0

GROUP BY p.ProductID, p.Name

ORDER BY TotalInventoryValue DESC;



-- ============================================
-- Top Inventory Value Products
-- ============================================


SELECT 
    p.ProductID,
    p.Name AS ProductName,

    inv.TotalInventoryQty,
    COALESCE(sales.NumberOfSales, 0) AS NumberOfSales,

    CASE
        WHEN COALESCE(sales.NumberOfSales, 0) < 0.10 * inv.TotalInventoryQty
        THEN 'Potential Dead Stock'

        WHEN COALESCE(sales.NumberOfSales, 0) < 0.33 * inv.TotalInventoryQty
        THEN 'Slow Moving'

        ELSE 'Healthy'
    END AS InventoryStatus

FROM production_product p

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        COUNT(DISTINCT SalesOrderID) AS NumberOfSales
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0

ORDER BY inv.TotalInventoryQty desc
LIMIT 1000;


-- ============================================
-- Inventory Risk Classification
-- ============================================


SELECT 
    p.ProductID,
    p.Name AS ProductName,

    inv.TotalInventoryQty,

    COALESCE(sales.TotalSoldQty, 0) AS TotalSoldQty,

    CASE
        WHEN COALESCE(sales.TotalSoldQty, 0) = 0
        THEN 'Dead Stock Risk'

        WHEN COALESCE(sales.TotalSoldQty, 0) < 0.10 * inv.TotalInventoryQty
        THEN 'Potential Dead Stock'

        WHEN COALESCE(sales.TotalSoldQty, 0) < 0.33 * inv.TotalInventoryQty
        THEN 'Slow Moving'

        ELSE 'Healthy'
    END AS InventoryStatus

FROM production_product p

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0
AND COALESCE(sales.TotalSoldQty, 0) = 0

ORDER BY TotalInventoryQty DESC
LIMIT 1000;


-- ============================================
-- Inventory Health Analysis
-- ============================================


SELECT 
    p.ProductID,
    p.Name AS ProductName,

    inv.TotalInventoryQty,

    COALESCE(sales.TotalSoldQty, 0) AS TotalSoldQty,

    ROUND(inv.TotalInventoryQty * p.StandardCost, 2) 
        AS DeadStockCostValue,

    ROUND(inv.TotalInventoryQty * p.ListPrice, 2) 
        AS PotentialRevenueValue

FROM production_product p

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0
AND COALESCE(sales.TotalSoldQty, 0) = 0

ORDER BY DeadStockCostValue DESC;


-- ============================================
-- Dead Stock Identification
-- ============================================


SELECT 
    p.ProductID,
    p.Name AS ProductName,

    ROUND(inv.TotalInventoryQty * p.StandardCost, 2) 
        AS DeadStockCostValue

FROM production_product p

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0
AND COALESCE(sales.TotalSoldQty, 0) = 0

ORDER BY DeadStockCostValue DESC
LIMIT 20;


-- ============================================
-- Dead Stock Financial Exposure
-- ============================================


SELECT 
    ROUND(
        SUM(inv.TotalInventoryQty * p.StandardCost),
        2
    ) AS TotalDeadStockCostValue,

    ROUND(
        SUM(inv.TotalInventoryQty * p.ListPrice),
        2
    ) AS TotalPotentialRevenueLoss

FROM production_product p

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0
AND COALESCE(sales.TotalSoldQty, 0) = 0;


-- ============================================
-- Top Dead Stock Products
-- ============================================


SELECT 
    ROUND(
        SUM(CASE 
            WHEN COALESCE(sales.TotalSoldQty, 0) = 0 
            THEN inv.TotalInventoryQty * p.StandardCost 
            ELSE 0 
        END), 2
    ) AS DeadStockCostValue,

    ROUND(
        SUM(inv.TotalInventoryQty * p.StandardCost), 2
    ) AS TotalInventoryCostValue,

    ROUND(
        SUM(CASE 
            WHEN COALESCE(sales.TotalSoldQty, 0) = 0 
            THEN inv.TotalInventoryQty * p.StandardCost 
            ELSE 0 
        END) 
        / SUM(inv.TotalInventoryQty * p.StandardCost) * 100, 2
    ) AS DeadStockPercentage

FROM production_product p

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0;


-- ============================================
-- Dead Stock Revenue Loss
-- ============================================


SELECT 
    pc.Name AS ProductCategory,

    ROUND(
        SUM(inv.TotalInventoryQty * p.StandardCost),
        2
    ) AS DeadStockCostValue

FROM production_product p

JOIN production_productsubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID

JOIN production_productcategory pc
    ON ps.ProductCategoryID = pc.ProductCategoryID

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0
AND COALESCE(sales.TotalSoldQty, 0) = 0

GROUP BY pc.Name

ORDER BY DeadStockCostValue DESC;


-- ============================================
-- Dead Stock Percentage Analysis
-- ============================================


SELECT 
    ps.Name AS ProductSubcategory,

    ROUND(
        SUM(inv.TotalInventoryQty * p.StandardCost),
        2
    ) AS DeadStockCostValue

FROM production_product p

JOIN production_productsubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID

JOIN production_productcategory pc
    ON ps.ProductCategoryID = pc.ProductCategoryID

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0
AND COALESCE(sales.TotalSoldQty, 0) = 0
AND pc.Name = 'Components'

GROUP BY ps.Name

ORDER BY DeadStockCostValue DESC;


-- ============================================
-- Dead Stock by Category
-- ============================================


SELECT 
    p.Name AS ProductName,

    ROUND(
        inv.TotalInventoryQty * p.StandardCost,
        2
    ) AS DeadStockCostValue,

    inv.TotalInventoryQty

FROM production_product p

JOIN production_productsubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE ps.Name = 'Wheels'
AND p.StandardCost > 0
AND p.ListPrice > 0
AND COALESCE(sales.TotalSoldQty, 0) = 0

ORDER BY DeadStockCostValue DESC;


-- ============================================
-- Dead Stock by Subcategory
-- ============================================

SELECT 
    p.Name AS ProductName,

    SUM(pi.Quantity) AS TotalInventoryQty,

    DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) AS DaysSinceLastUpdate,

    CASE
        WHEN DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) <= 30
        THEN 'Healthy'

        WHEN DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) <= 90
        THEN 'Aging'

        WHEN DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) <= 180
        THEN 'High Risk'

        ELSE 'Critical'
    END AS AgingStatus

FROM production_product p

JOIN production_productinventory pi
    ON p.ProductID = pi.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0

GROUP BY p.ProductID, p.Name

ORDER BY DaysSinceLastUpdate DESC;


-- ============================================
-- Dead Stock Wheels Analysis
-- ============================================

SELECT 
    p.ProductID,
    p.Name AS ProductName,

    SUM(pi.Quantity) AS TotalInventoryQty,

    COALESCE(sales.TotalSoldQty, 0) AS TotalSoldQty,

    DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) AS DaysSinceLastUpdate,

    ROUND(SUM(pi.Quantity) * p.StandardCost, 2) AS DeadStockCostValue,

    CASE
        WHEN COALESCE(sales.TotalSoldQty, 0) = 0
             AND DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) > 180
        THEN 'Critical Dead Stock'

        WHEN COALESCE(sales.TotalSoldQty, 0) = 0
        THEN 'Dead Stock Risk'

        WHEN DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) > 180
        THEN 'Aging Inventory Risk'

        ELSE 'Healthy'
    END AS FinalRiskStatus

FROM production_product p

JOIN production_productinventory pi
    ON p.ProductID = pi.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0

GROUP BY 
    p.ProductID,
    p.Name,
    p.StandardCost,
    sales.TotalSoldQty

ORDER BY DeadStockCostValue DESC
LIMIT 1000;


-- ============================================
-- Inventory Aging Analysis
-- ============================================


SELECT 
    p.ProductID,
    p.Name AS ProductName,

    SUM(pi.Quantity) AS TotalInventoryQty,

    COALESCE(sales.TotalSoldQty, 0) AS TotalSoldQty,

    DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) AS DaysSinceLastUpdate,

    ROUND(SUM(pi.Quantity) * p.StandardCost, 2) AS InventoryCostValue,

    CASE

        WHEN COALESCE(sales.TotalSoldQty, 0) = 0
             AND DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) > 180
             AND ROUND(SUM(pi.Quantity) * p.StandardCost, 2) > 50000
        THEN 'Critical Priority'

        WHEN COALESCE(sales.TotalSoldQty, 0) = 0
             AND ROUND(SUM(pi.Quantity) * p.StandardCost, 2) > 10000
        THEN 'High Priority'

        WHEN DATEDIFF(CURDATE(), MAX(pi.ModifiedDate)) > 180
        THEN 'Medium Priority'

        ELSE 'Low Priority'

    END AS ActionPriority

FROM production_product p

JOIN production_productinventory pi
    ON p.ProductID = pi.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0

GROUP BY 
    p.ProductID,
    p.Name,
    p.StandardCost,
    sales.TotalSoldQty

ORDER BY InventoryCostValue DESC
LIMIT 1000;


-- ============================================
-- Inventory Aging Risk Status
-- ============================================


SELECT 

    COUNT(DISTINCT p.ProductID) AS TotalProducts,

    SUM(
        CASE
            WHEN COALESCE(sales.TotalSoldQty, 0) = 0
            THEN 1
            ELSE 0
        END
    ) AS DeadStockProducts,

    ROUND(
        SUM(
            CASE
                WHEN COALESCE(sales.TotalSoldQty, 0) = 0
                THEN inv.TotalInventoryQty * p.StandardCost
                ELSE 0
            END
        ), 2
    ) AS DeadStockValue,

    ROUND(
        SUM(inv.TotalInventoryQty * p.StandardCost),
        2
    ) AS TotalInventoryValue,

    ROUND(
        (
            SUM(
                CASE
                    WHEN COALESCE(sales.TotalSoldQty, 0) = 0
                    THEN inv.TotalInventoryQty * p.StandardCost
                    ELSE 0
                END
            )
            /
            SUM(inv.TotalInventoryQty * p.StandardCost)
        ) * 100,
        2
    ) AS DeadStockPercentage

FROM production_product p

JOIN (
    SELECT 
        ProductID,
        SUM(Quantity) AS TotalInventoryQty
    FROM production_productinventory
    GROUP BY ProductID
) inv
    ON p.ProductID = inv.ProductID

LEFT JOIN (
    SELECT 
        ProductID,
        SUM(OrderQty) AS TotalSoldQty
    FROM sales_salesorderdetail
    GROUP BY ProductID
) sales
    ON p.ProductID = sales.ProductID

WHERE p.StandardCost > 0
AND p.ListPrice > 0;