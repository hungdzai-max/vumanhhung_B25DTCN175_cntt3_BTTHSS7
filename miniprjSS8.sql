CREATE DATABASE bookstoreDB;
USE bookstoreDB;

-- câu 1 thiết kế cơ sở dữ liệu 
CREATE TABLE Category(
       category_id INT PRIMARY KEY AUTO_INCREMENT,
       category_name VARCHAR(100) NOT NULL,
       description VARCHAR(255)
);

CREATE TABLE Book(
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL, 
    status INT,
    pulish_date DATE,
    price DECIMAL(10,2),
    FOREIGN KEY (category_id) references Category(category_id)
);

CREATE TABLE BookOrder(
      order_id INT PRIMARY KEY AUTO_INCREMENT,
      customer_name VARCHAR(100) NOT NULL,
      book_id INT,
      order_date date default(current_date()),
      delivery_date date,
      FOREIGN KEY (book_id) references Book (book_id) on delete cascade 
);
-- câu 2 thay đổi cấu trúc 
-- thêm cột 
ALTER TABLE Book
add author_name VARCHAR(100) NOT NULL;

-- sửa kiểu dữ liệu 
ALTER TABLE BookOrder 
MODIFY customer_name VARCHAR(200) NOT NULL;

-- thêm ràng buộc 
ALTER TABLE BookOder 
ADD CONSTRAINT check (delivery_date >= order_date);

-- câu 3 thêm mới dữ liệu 
-- bảng category 
INSERT INTO Category (category_id, category_name, description) VALUES 
('IT & Tech', 'sách lập trình'),
('Business', 'sách kinh doanh'),
('Novel', 'tiểu thuyết');

-- bảng book 
INSERT INTO Book (book_id, title, status, publish_date, price, category_id, author_name) VALUES 
(1, 'clean code', 1, '2020-05-10', 500000, 1, 'robertC Martin'),
(2, 'đắc nhân tâm',0,'2018-08-20', 150000, 2, 'Dale carnegie'),
(3, 'javascript nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle simpson'),
(4, 'nhà giả kim', 0, '2015-11-25', 120000, 3, 'Paulo coelho');

-- bảng BookOrder 
INSERT INTO BookOrder (order_id, customer_name, book_id, order_date, delivery_date) VALUES 
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

-- cập nhật dữ liệu 
UPDATE Book 
set price = +500000 
WHERE category_id= (SELECT category_id
       FROM category
       WHERE category_id = 1);

UPDATE BookOrder 
set delivery_date = '2025-12-31'
WHERE delivery_date = null;

-- 3 xóa dữ liệu 
delete from BookOrder;

-- câu 4 truy vấn dữ liệu nâng cao 

-- CASE & AS 
SELECT title , author_name,
     CASE status 
     WHEN status = 1 THEN 'còn hàng'
     ELSE 'hết hàng'
     END AS check_status 
     FROM book;
     
-- hàm hệ thống 
SELECT 
UPPER(tilte) AS title_uppercase,
author_name,
TIMESTAMPDIFF (year, publish_date , currdate())
FROM book;

-- inner join 
SELECT  b.title, b.price, c.category 


 








