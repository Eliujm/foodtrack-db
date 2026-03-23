USE foodtrack_db


CREATE TABLE truck (
foodtruck_id INT PRIMARY KEY,
name VARCHAR(100),
cuisine_type VARCHAR(100),
city VARCHAR(100)

)


-- the lines of code below allow us to see all the keys primaries and foreigns
SELECT * FROM sys.key_constraints
SELECT * FROM SYS.foreign_keys
-- if we run the code below we will drop the foreig key from product
ALTER TABLE product
DROP CONSTRAINT FK__Product__foodtru__5CD6CB2B;
--removing the primary key to truncate truck table
ALTER TABLE truck
DROP CONSTRAINT PK__truck__AFEADF3DAD071ADC;
-- as we can see there is a table call orders there is a foreign key there too let's remove it
ALTER TABLE orders
DROP CONSTRAINT FK__orders__total__4BAC3F29;
-- now we can truncate truck
TRUNCATE TABLE truck
--empty table
SELECT * FROM truck

--importing date

BULK INSERT truck
FROM 'C:\henrylocal\Module_2\databases_provided\foodtrucks.csv'
WITH(
	FIRSTROW = 2,
	FIELDTERMINATOR =',',
	ROWTERMINATOR = '\n' )
	
SELECT * FROM truck
-- setting a primary key after removing it 
 ALTER TABLE truck
 ADD  CONSTRAINT pk
 PRIMARY KEY (foodtruck_id);

 -- below we  create a table product and  import the data to that table with bulk 


CREATE TABLE Product(
product_id INT PRIMARY KEY,
foodtruck_id INT,
name VARCHAR(100),
price NUMERIC(10,3),
stock INT,
FOREIGN KEY (foodtruck_id)REFERENCES truck(foodtruck_id)
)

SELECT * FROM sys.key_constraints
BULK INSERT Product
FROM 'C:\henrylocal\Module_2\databases_provided\products.csv'
WITH(
	FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n')
-- the pice of code below besacally allow us to confirm if our server is reading the files due to the premissions granted
	
xp_fileexist  "C:\henrylocal\Module_2\databases_provided\products.csv"
SELECT servicename, service_account
FROM sys.dm_server_services;


CREATE TABLE orders (
order_id NVARCHAR(100) PRIMARY KEY,
foodtruck_id INT,
order_date DATE,
status VARCHAR(100),
total INT
FOREIGN KEY (foodtruck_id) REFERENCES truck(foodtruck_id)
)

-- here we are going to import the data for orders

BULK INSERT orders 
FROM "C:\henrylocal\Module_2\databases_provided\orders.csv"
WITH(
	FORMAT = 'CSV',
	FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n'
	)
	
-- now we are going ahead and check the table 
	
SELECT * FROM orders

-- time for us to create another table regarless if depens of product, truck or orders
CREATE TABLE order_items(
order_item_id INT PRIMARY KEY,
order_id NVARCHAR(100),
product_id INT,
quantity INT,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES Product(product_id)
)

BULK INSERT order_items 
FROM "C:\henrylocal\Module_2\databases_provided\order_items.csv"
WITH(
	FORMAT ='CSV',
	FIRSTROW = 2,
	FIELDTERMINATOR =',',
	ROWTERMINATOR = '\n')
	
SELECT * FROM product
	
--trying to use group by
SELECT foodtruck_id, SUM(stock) as stk
FROM Product
GROUP BY foodtruck_id
HAVING SUM(stock) > 200

SELECT DISTINCT foodtruck_id
FROM Product

-- using arimetic operators
SELECT product_id, stock +200
FROM product

-- using between and and
SELECT * FROM Product
WHERE stock BETWEEN 100 AND 120

/* WE CAN ALSO FILTER USING DIFFERENT 
 COLUMNS WITH THE LOGIC OPERATOR AND OR NOT
*/
SELECT * FROM Product
WHERE foodtruck_id = 1 OR price <= 30

--using coalesce
SELECT COALESCE(price,product_id,'N\A') FROM Product