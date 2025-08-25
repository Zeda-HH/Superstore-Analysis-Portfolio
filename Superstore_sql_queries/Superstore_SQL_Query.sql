   --Creating_Database--
USE SS_DB;
  --Creating_Tables
CREATE TABLE cleaned_superstore (
    RowID INT PRIMARY KEY,
    OrderID NVARCHAR(50),
    OrderDate DATE,
    ShipDate DATE,
    ShipMode NVARCHAR(50),
    CustomerID NVARCHAR(50),
    CustomerName NVARCHAR(100),
    Segment NVARCHAR(50),
    Country NVARCHAR(50),
    City NVARCHAR(100),
    State NVARCHAR(100),
    PostalCode NVARCHAR(20),
    Region NVARCHAR(50),
    ProductID NVARCHAR(50),
    Category NVARCHAR(50),
    SubCategory NVARCHAR(50),
    ProductName NVARCHAR(255),
    Sales FLOAT,
    Quantity INT,
    Discount FLOAT,
    Profit FLOAT
);
  
  --Loading_Data

BULK INSERT cleaned_superstore
FROM 'C:\Users\Zeda\Downloads\cleaned_superstore.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 5,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
);
  
  --Queries_Total_sales--Total_profits--Total_quantity

SELECT 
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM cleaned_superstore;

  --Sales by Category

    SELECT 
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

--Sales_region
    SELECT 
     Region,
      SUM(Sales) AS Total_sales,
      SUM(Profit) as Total_profit
    FROM cleaned_superstore
	GROUP BY Region
	ORDER BY Total_sales DESC;
    
	--Top 10 Customers

	
	--Monthly sales trend--

	SELECT 
	   YEAR(OrderDate) AS Year,
	   MONTH(OrderDate) AS Month,
	     SUM(sales) AS Total_Sales
      FROM cleaned_superstore
	  GROUP BY YEAR(OrderDate), MONTH(OrderDate)
	  ORDER BY Year, Month;

	  --Profit by Sub_Catagory--

SELECT 
    SubCategory,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
    FROM cleaned_superstore
    GROUP BY SubCategory
    ORDER BY Total_Profit DESC;

      
	  SELECT TOP 5
    ProductName,
    SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY ProductName
ORDER BY Total_Profit DESC;

