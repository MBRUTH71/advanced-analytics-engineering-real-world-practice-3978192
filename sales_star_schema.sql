SELECT * FROM
sales_data_cleaned;

CREATE TABLE sales_data_cleaned AS
SELECT * FROM sales_data;

UPDATE sales_data_cleaned
SET OrderDate = replace(replace(OrderDate,'"',''),'''','');

CREATE TABLE DimDate AS
SELECT DISTINCT OrderDate,
 strftime('%Y', OrderDate) AS Year,
 strftime('%m', OrderDate) AS Month,
 strftime('%d', OrderDate) AS Day,
 strftime('%w', OrderDate) AS DayOfWeek,
 strftime('%W', OrderDate) AS WeekNumber,
 case strftime('%w', OrderDate) WHEN '0' THEN '1' WHEN '6' THEN '1' ELSE '0' END AS IsWeekend
 from sales_data_cleaned;

CREATE TABLE DimEmps AS
 SELECT DISTINCT
 s.EmpId, s.EmpName, s.EmpTitle, s.SalesReg, r.StartDate
 FROM sales_data_cleaned s
 left join reps_data r on s.empid = r.empid;

 CREATE TABLE DimCust AS
 SELECT DISTINCT
 CustID, CustName, CustType, CustState
 FROM sales_data_cleaned

 CREATE TABLE DimProd AS
 SELECT DISTINCT
 ProdNumber, ProdName, ProdCategory
 FROM sales_data_cleaned

 CREATE TABLE FactOrder AS
 SELECT DISTINCT
 OrderNum, OrderDate, OrderType, EmpId, CustID, ProdNumber,
 Quantity, Price, Discount, OrderTotal
 from sales_data_cleaned