/* THIẾT KẾ DỮ LIỆU :
BƯỚC 1: PHÂN TÍCH YÊU CẦU 
          QUẢN LÍ CỬA HÀNG 
          1. Quản lý danh mục 

B2: XÁC ĐỊNH CÁC THỰC  THỂ
Gồm 2 thực thể :
         1.CATEGORY;
         2.products;
B3:XÁC ĐỊNH CÁC THUỘC TÍNH RÀNG BUỘC DỮ LIỆU   
category:
         category_id,
         category_name 
         price 
         stock 
         category_id
*/


CREATE DATABASE ShopManager;
USE shopManager;

CREATE TABLE Categories(
  category_id INT PRIMARY KEY  AUTO_INCREMENT,
  category_name VARCHAR(50) NOT NULL
);
CREATE TABLE Products(
   product_id INT AUTO_INCREMENT primary key,
   product_name VARCHAR(50) NOT NULL,
   price DECIMAL(10,2) NOT NULL CHECK (price > 0),
   stock INT CHECK (stock >=0) DEFAULT 0,
   category_id INT NOT NULL,
   FOREIGN KEY(category_id) REFERENCES Categories(category_id)
   );
   

   
INSERT INTO Categories(category_name)
VALUE('ĐIỆN TỬ'),
('THỜI TRANG');
INSERT INTO Products (product_name,price,stock,category_id)
VALUE('Iphone 15','25000000','10',1),
('Samsung S23','20000000','5',1),
('Iphone 15','5000000','50',2),
('Giày thể thao','12000000','20',2); 


-- cập nhật giá tri mới 
UPDATE Products
SET  price=26000000
WHERE product_id=1;

UPDATE Products
SET price=price+10;

-- XÓA  DỮ LIỆU
DELETE FROM Products 
WHERE product_id=4;

DELETE FROM Poducts 
WHERE price<1000000;

-- TRUY VẤN 
SELECT * FROM Products ;

SELECT *FROM Products 
WHERE stock>=15 ;

SELECT *FROM Products 
WHERE 1000000<=price>=25000000;

SELECT *FROM Products 
WHERE stock>0 AND NOT product_id=1;

SELECT *FROM Products 
WHERE price>500000 AND NOT category_id=2;





