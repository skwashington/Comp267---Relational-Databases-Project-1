

mysql> create database HotelDB;
Query OK, 1 row affected (0.005 sec)

mysql> use HotelDB
Database changed
mysql> CREATE TABLE RoomCategories ( CategoryID INT AUTO_INCREMENT PRIMARY KEY, CategoryName VARCHAR(50) NOT NULL, Price DECIMAL(10,2) NOT NULL ); -- Rooms CREATE TABLE Rooms ( RoomID INT AUTO_INCREMENT PRIMARY KEY, RoomNumber VARCHAR(10) NOT NULL, CategoryID INT, FOREIGN KEY (CategoryID) REFERENCES RoomCategories(CategoryID) ); -- Customers CREATE TABLE Customers ( CustomerID INT AUTO_INCREMENT PRIMARY KEY, FirstName VARCHAR(50), LastName VARCHAR(50), Phone VARCHAR(15), Email VARCHAR(100) ); -- Employees CREATE TABLE Employees ( EmployeeID INT AUTO_INCREMENT PRIMARY KEY, FirstName VARCHAR(50), LastName VARCHAR(50), Role VARCHAR(50) ); -- Bookings CREATE TABLE Bookings ( BookingID INT AUTO_INCREMENT PRIMARY KEY, CustomerID INT, RoomID INT, EmployeeID INT, CheckIn DATE, CheckOut DATE, FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID), FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID), FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) ); -- Food and Beverages CREATE TABLE FoodAndBeverages ( ItemID INT AUTO_INCREMENT PRIMARY KEY, ItemName VARCHAR(100), Price DECIMAL(10,2) ); -- Bills CREATE TABLE Bills ( BillID INT AUTO_INCREMENT PRIMARY KEY, BookingID INT, TotalAmount DECIMAL(10,2), FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ); -- Payments CREATE TABLE Payments ( PaymentID INT AUTO_INCREMENT PRIMARY KEY, BillID INT, PaymentDate DATE, Amount DECIMAL(10,2), Method VARCHAR(50), FOREIGN KEY (BillID) REFERENCES Bills(BillID) );
Query OK, 0 rows affected (0.010 sec)

mysql> show tables;
+-------------------+
| Tables_in_hoteldb |
+-------------------+
| RoomCategories    |
+-------------------+
1 row in set (0.002 sec)

mysql> creatr table rooms (
    -> room ID INT AUTO_INCREMENT PRIMARY KEY,
    -> );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'creatr table rooms (
room ID INT AUTO_INCREMENT PRIMARY KEY,
)' at line 1
mysql> open HotelDB
    -> CREATE TABLE RoomCategories(
    -> );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'open HotelDB
CREATE TABLE RoomCategories(
)' at line 1
mysql> -- Create database
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE DATABASE HotelDB;
ERROR 1007 (HY000): Can't create database 'HotelDB'; database exists
mysql> USE HotelDB;
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> 
mysql> -- Room Categories
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE RoomCategories (
    ->     CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    ->     CategoryName VARCHAR(50) NOT NULL,
    ->     Price DECIMAL(10,2) NOT NULL
    -> );
ERROR 1050 (42S01): Table 'roomcategories' already exists
mysql> 
mysql> -- Rooms
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE Rooms (
    ->     RoomID INT AUTO_INCREMENT PRIMARY KEY,
    ->     RoomNumber VARCHAR(10) NOT NULL UNIQUE,
    ->     CategoryID INT NOT NULL,
    ->     FOREIGN KEY (CategoryID) REFERENCES RoomCategories(CategoryID)
    ->         ON DELETE CASCADE
    -> );
Query OK, 0 rows affected (0.016 sec)

mysql> 
mysql> -- Customers
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE Customers (
    ->     CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    ->     FirstName VARCHAR(50) NOT NULL,
    ->     LastName VARCHAR(50) NOT NULL,
    ->     Phone VARCHAR(15),
    ->     Email VARCHAR(100) UNIQUE
    -> );
Query OK, 0 rows affected (0.010 sec)

mysql> 
mysql> -- Employees
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE Employees (
    ->     EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    ->     FirstName VARCHAR(50) NOT NULL,
    ->     LastName VARCHAR(50) NOT NULL,
    ->     Role VARCHAR(50) NOT NULL
    -> );
Query OK, 0 rows affected (0.006 sec)

mysql> 
mysql> -- Bookings
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE Bookings (
    ->     BookingID INT AUTO_INCREMENT PRIMARY KEY,
    ->     CustomerID INT NOT NULL,
    ->     RoomID INT NOT NULL,
    ->     EmployeeID INT NOT NULL,
    ->     CheckIn DATE NOT NULL,
    ->     CheckOut DATE NOT NULL,
    ->     FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
    ->         ON DELETE CASCADE,
    ->     FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID)
    ->         ON DELETE CASCADE,
    ->     FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
    ->         ON DELETE SET NULL
    -> );
ERROR 1830 (HY000): Column 'EmployeeID' cannot be NOT NULL: needed in a foreign key constraint 'bookings_ibfk_3' SET NULL
mysql> 
mysql> -- Food and Beverages
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE FoodAndBeverages (
    ->     ItemID INT AUTO_INCREMENT PRIMARY KEY,
    ->     ItemName VARCHAR(100) NOT NULL,
    ->     Price DECIMAL(10,2) NOT NULL
    -> );
Query OK, 0 rows affected (0.010 sec)

mysql> 
mysql> -- Bills
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE Bills (
    ->     BillID INT AUTO_INCREMENT PRIMARY KEY,
    ->     BookingID INT NOT NULL,
    ->     TotalAmount DECIMAL(10,2) NOT NULL,
    ->     FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
    ->         ON DELETE CASCADE
    -> );
ERROR 1824 (HY000): Failed to open the referenced table 'Bookings'
mysql> 
mysql> -- Junction table: Bill ↔ FoodAndBeverages
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE BillItems (
    ->     BillItemID INT AUTO_INCREMENT PRIMARY KEY,
    ->     BillID INT NOT NULL,
    ->     ItemID INT NOT NULL,
    ->     Quantity INT DEFAULT 1,
    ->     FOREIGN KEY (BillID) REFERENCES Bills(BillID)
    ->         ON DELETE CASCADE,
    ->     FOREIGN KEY (ItemID) REFERENCES FoodAndBeverages(ItemID)
    -> );
ERROR 1824 (HY000): Failed to open the referenced table 'Bills'
mysql> 
mysql> -- Payments
Query OK, 0 rows affected (0.000 sec)

mysql> CREATE TABLE Payments (
    ->     PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    ->     BillID INT NOT NULL,
    ->     PaymentDate DATE NOT NULL,
    ->     Amount DECIMAL(10,2) NOT NULL,
    ->     Method VARCHAR(50) NOT NULL,
    ->     FOREIGN KEY (BillID) REFERENCES Bills(BillID)
    ->         ON DELETE CASCADE
    -> );
ERROR 1824 (HY000): Failed to open the referenced table 'Bills'
mysql> OPEN HotelDB
    -> CREATE TABLE CUSTOMERS (
    -> ID VARCHAR(12)
    -> NAME VARCHAR(100)
    -> ADDRESS VARCHAR(100)
    -> PHONENUMBER VARCHAR(15)
    -> CHECKIN DATE
    -> CHECKOUT DATE
    -> );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'OPEN HotelDB
CREATE TABLE CUSTOMERS (
ID VARCHAR(12)
NAME VARCHAR(100)
ADDRESS V' at line 1
mysql> USE HotelDB;
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> use HotelDB
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> show tables;
+-------------------+
| Tables_in_hoteldb |
+-------------------+
| Customers         |
| Employees         |
| FoodAndBeverages  |
| RoomCategories    |
| Rooms             |
+-------------------+
5 rows in set (0.002 sec)

mysql> desc Customers
    -> ;
+------------+--------------+------+-----+---------+----------------+
| Field      | Type         | Null | Key | Default | Extra          |
+------------+--------------+------+-----+---------+----------------+
| CustomerID | int          | NO   | PRI | NULL    | auto_increment |
| FirstName  | varchar(50)  | NO   |     | NULL    |                |
| LastName   | varchar(50)  | NO   |     | NULL    |                |
| Phone      | varchar(15)  | YES  |     | NULL    |                |
| Email      | varchar(100) | YES  | UNI | NULL    |                |
+------------+--------------+------+-----+---------+----------------+
5 rows in set (0.004 sec)

mysql> DROP TABLE IF EXISTS CUSTOMERS;
Query OK, 0 rows affected (0.010 sec)

mysql> SHOW TABLES
    -> ;
+-------------------+
| Tables_in_hoteldb |
+-------------------+
| Employees         |
| FoodAndBeverages  |
| RoomCategories    |
| Rooms             |
+-------------------+
4 rows in set (0.002 sec)

mysql> CREATE TABLE CUSTOMERS (
    ->     ID VARCHAR(12) PRIMARY KEY,
    ->     NAME VARCHAR(100),
    ->     ADDRESS VARCHAR(100),
    ->     PHONENUMBER VARCHAR(15),
    ->     CHECKIN DATE,
    ->     CHECKOUT DATE
    -> );
Query OK, 0 rows affected (0.011 sec)

mysql> SHOW TABLES
    -> ;
+-------------------+
| Tables_in_hoteldb |
+-------------------+
| CUSTOMERS         |
| Employees         |
| FoodAndBeverages  |
| RoomCategories    |
| Rooms             |
+-------------------+
5 rows in set (0.004 sec)

mysql> DESC CUSTOMERS
    -> ;
+-------------+--------------+------+-----+---------+-------+
| Field       | Type         | Null | Key | Default | Extra |
+-------------+--------------+------+-----+---------+-------+
| ID          | varchar(12)  | NO   | PRI | NULL    |       |
| NAME        | varchar(100) | YES  |     | NULL    |       |
| ADDRESS     | varchar(100) | YES  |     | NULL    |       |
| PHONENUMBER | varchar(15)  | YES  |     | NULL    |       |
| CHECKIN     | date         | YES  |     | NULL    |       |
| CHECKOUT    | date         | YES  |     | NULL    |       |
+-------------+--------------+------+-----+---------+-------+
6 rows in set (0.003 sec)

mysql> -- Switch to your database
Query OK, 0 rows affected (0.000 sec)

mysql> USE HotelDB;
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> 
mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> -- BOOKINGS TABLE
Query OK, 0 rows affected (0.000 sec)

mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> DROP TABLE IF EXISTS BOOKINGS;
Query OK, 0 rows affected, 1 warning (0.002 sec)

mysql> 
mysql> CREATE TABLE BOOKINGS (
    ->     CUSTOMERID VARCHAR(12),
    ->     BOOKINGID VARCHAR(12) PRIMARY KEY,
    ->     ROOMNUMBER VARCHAR(20),
    ->     ROOMCATEGORY VARCHAR(20),
    ->     BOOKINGDATE DATE
    -> );
Query OK, 0 rows affected (0.007 sec)

mysql> 
mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> -- ROOMS TABLE
Query OK, 0 rows affected (0.000 sec)

mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> DROP TABLE IF EXISTS ROOMS;
Query OK, 0 rows affected (0.006 sec)

mysql> 
mysql> CREATE TABLE ROOMS (
    ->     ROOMNUMBER VARCHAR(10) PRIMARY KEY,
    ->     ROOMCATEGORY VARCHAR(20),
    ->     CAPACITY INT
    -> );
Query OK, 0 rows affected (0.007 sec)

mysql> 
mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> -- ROOM CATEGORIES TABLE
Query OK, 0 rows affected (0.000 sec)

mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> DROP TABLE IF EXISTS ROOMCATEGORIES;
Query OK, 0 rows affected (0.006 sec)

mysql> 
mysql> CREATE TABLE ROOMCATEGORIES (
    ->     CATEGORIES VARCHAR(20) PRIMARY KEY,
    ->     PRICE DECIMAL(10,2)
    -> );
Query OK, 0 rows affected (0.009 sec)

mysql> 
mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> -- FOOD AND BEVERAGES TABLE
Query OK, 0 rows affected (0.000 sec)

mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> DROP TABLE IF EXISTS FOODANDBEVERAGES;
Query OK, 0 rows affected (0.005 sec)

mysql> 
mysql> CREATE TABLE FOODANDBEVERAGES (
    ->     ITEMID VARCHAR(12) PRIMARY KEY,
    ->     TYPE VARCHAR(10),
    ->     PRICE DECIMAL(10,2)
    -> );
Query OK, 0 rows affected (0.005 sec)

mysql> 
mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> -- BILLS TABLE
Query OK, 0 rows affected (0.000 sec)

mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> DROP TABLE IF EXISTS BILLS;
Query OK, 0 rows affected, 1 warning (0.002 sec)

mysql> 
mysql> CREATE TABLE BILLS (
    ->     BILLID VARCHAR(12) PRIMARY KEY,
    ->     BOOKINGID VARCHAR(12),
    ->     FOODTOTAL DECIMAL(10,2),
    ->     DRINKTOTAL DECIMAL(10,2),
    ->     TOTALDUE DECIMAL(10,2)
    -> );
Query OK, 0 rows affected (0.007 sec)

mysql> 
mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> -- PAYMENTS TABLE
Query OK, 0 rows affected (0.000 sec)

mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> DROP TABLE IF EXISTS PAYMENTS;
Query OK, 0 rows affected, 1 warning (0.001 sec)

mysql> 
mysql> CREATE TABLE PAYMENTS (
    ->     BILLITEMID VARCHAR(12) PRIMARY KEY,
    ->     BILLID VARCHAR(12),
    ->     ITEMID VARCHAR(12),
    ->     TOTALPRICE DECIMAL(10,2)
    -> );
Query OK, 0 rows affected (0.007 sec)

mysql> 
mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> -- EMPLOYEE TABLE
Query OK, 0 rows affected (0.000 sec)

mysql> -- ----------------------
Query OK, 0 rows affected (0.000 sec)

mysql> DROP TABLE IF EXISTS EMPLOYEE;
Query OK, 0 rows affected, 1 warning (0.001 sec)

mysql> 
mysql> CREATE TABLE EMPLOYEE (
    ->     EMPLOYEEID VARCHAR(12) PRIMARY KEY,
    ->     HOTELSECTOR VARCHAR(50)
    -> );
Query OK, 0 rows affected (0.008 sec)

mysql> SHOW TABLES
    -> ;
+-------------------+
| Tables_in_hoteldb |
+-------------------+
| BILLS             |
| BOOKINGS          |
| CUSTOMERS         |
| EMPLOYEE          |
| Employees         |
| FOODANDBEVERAGES  |
| PAYMENTS          |
| ROOMCATEGORIES    |
| ROOMS             |
+-------------------+
9 rows in set (0.002 sec)

mysql> DESC BILLS
    -> ;
+------------+---------------+------+-----+---------+-------+
| Field      | Type          | Null | Key | Default | Extra |
+------------+---------------+------+-----+---------+-------+
| BILLID     | varchar(12)   | NO   | PRI | NULL    |       |
| BOOKINGID  | varchar(12)   | YES  |     | NULL    |       |
| FOODTOTAL  | decimal(10,2) | YES  |     | NULL    |       |
| DRINKTOTAL | decimal(10,2) | YES  |     | NULL    |       |
| TOTALDUE   | decimal(10,2) | YES  |     | NULL    |       |
+------------+---------------+------+-----+---------+-------+
5 rows in set (0.002 sec)

mysql> 
