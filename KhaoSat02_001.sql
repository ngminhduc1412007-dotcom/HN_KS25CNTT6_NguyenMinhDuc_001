-- Tao va dung database
CREATE DATABASE book_management;
USE book_management;

-- Phan 1
-- Tao bang books
CREATE TABLE books (
	book_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(150) NOT NULL UNIQUE,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL CHECK(status IN ('Available', 'Borrowed', 'Lost'))
);

-- Tao bang members
CREATE TABLE members (
	member_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    membership_type VARCHAR(50) NOT NULL CHECK(membership_type IN ('Student', 'Teacher', 'Guest'))
);

-- Tao bang loans
CREATE TABLE loans (
	loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    member_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    loan_date DATE NOT NULL,
    return_date DATE
);

-- Tao bang fines
CREATE TABLE fines (
	fine_id INT PRIMARY KEY AUTO_INCREMENT,
    loan_id INT NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
    fine_amount DECIMAL(10, 2) NOT NULL,
    fine_reason VARCHAR(255) NOT NULL
);

-- Yeu cau bo sung
-- Cau 1
ALTER TABLE books 
ADD CONSTRAINT price CHECK(price > 0);

-- Cau 2
ALTER TABLE books 
MODIFY status VARCHAR(20) DEFAULT 'Available';

-- Cau 3
ALTER TABLE books
ADD COLUMN published_year INT;

-- Phan 2
-- Chen du lieu
INSERT INTO books (book_id, title, author, category, price, status, published_year) VALUES
('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);

INSERT INTO members (member_id, full_name, email, phone, membership_type) VALUES
('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');

INSERT INTO loans (loan_id, book_id, member_id, loan_date, return_date) VALUES
(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
(2, 'B04', 'M03', '2025-11-12', NULL),
(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
(4, 'B02', 'M05', '2025-12-01', NULL),
(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
(6, 'B05', 'M03', '2025-12-10', NULL);

INSERT INTO fines (fine_id, loan_id, fine_amount, fine_reason) VALUES
(1, 1, 15000.00, 'Quá hạn 5 ngày'),
(2, 3, 5000.00, 'Làm rách trang sách'),
(3, 5, 20000.00, 'Quá hạn 7 ngày');

SET SQL_SAFE_UPDATES = 0;

-- Yeu cau cap nhat / xoa
-- Cau 1
UPDATE members 
SET membership_type = 'Teacher'
WHERE member_id = 'M01';

-- Cau 2
UPDATE books 
SET price = price * 1.05
WHERE category = 'Công nghệ';

-- Cau 3
DELETE FROM fines
WHERE fine_amount < 10000;

-- Cau 4
UPDATE books
SET status = 'Lost'
WHERE published_year < 2020;

-- CAu 5
UPDATE loans
SET return_date = DATE(now())
WHERE member_id = 'M01';

-- Phan 3
-- Co ban
-- Cau 1
SELECT book_id, title, author, category, price, status, published_year
FROM books 
WHERE price BETWEEN 100000 AND 500000;

-- Cau 2
SELECT full_name, email
FROM members 
WHERE full_name LIKE '%Nguyễn%';

-- Cau 3
SELECT title, author
FROM books 
ORDER BY price DESC;

-- Cau 4
SELECT book_id, title, author, category, price, status, published_year
FROM books 
ORDER BY published_year DESC
LIMIT 3;

-- Cau 5
SELECT loan_id, book_id, member_id, loan_date, return_date
FROM loans
WHERE MONTH(loan_date) = '11' AND YEAR(loan_date) = '2025';

-- Cau 6
SELECT book_id, title, author, category, price, status, published_year
FROM books  
WHERE title LIKE ('L%') OR ('%n');

-- Cau 7
SELECT loan_id, book_id, member_id, loan_date, return_date
FROM loans
WHERE loan_date BETWEEN '2025-11-01' AND '2025-12-15';

-- Cau 8
SELECT member_id, full_name, phone
FROM members 
ORDER BY full_name ASC;

-- Nang cao
-- Cau 1
SELECT  l.loan_id, m.full_name, b.title, l.loan_date
FROM loans l
INNER JOIN books b
ON b.book_id = l.book_id
INNER JOIN members m
ON m.member_id = l.member_id
WHERE membership_type = 'Student';

-- Cau 2
SELECT category, COUNT(category) AS category_number
FROM books 
GROUP BY category;

-- Cau 3
SELECT member_id, SUM(member_id) AS total_loan
FROM loans
GROUP BY member_id;

-- Cau 5
SELECT loan_id, SUM(fine_amount) AS total_fine 
FROM fines
GROUP BY loan_id;

-- Cau 6
SELECT member_id, COUNT(DISTINCT book_id) AS count_loan_book
FROM loans
GROUP BY member_id
HAVING COUNT(DISTINCT book_id) >= 2;