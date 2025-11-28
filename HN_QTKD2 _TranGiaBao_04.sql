-- PHẦN I: THIẾT KẾ VÀ KHỞI TẠO CSDL

-- Câu 1: Tạo CSDL và các bảng

-- Tạo CSDL
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Tạo bảng Readers
CREATE TABLE Readers (
    reader_id INT AUTO_INCREMENT PRIMARY KEY,
    reader_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);

-- Tạo bảng Books
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    book_title VARCHAR(100) NOT NULL,
    author VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);

-- Tạo bảng BorrowRecords
CREATE TABLE BorrowRecords (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    reader_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);
-- Câu 2: Thêm dữ liệu

-- Thêm dữ liệu vào bảng Readers
INSERT INTO Readers (reader_name, phone_number, email, address)
 VALUES('Nguyen Van An', '0901111111', 'an.nguyen@email.com', 'Ha Noi'),
('Tran Thi Binh', '0902222222', 'binh.tran@email.com', 'Hai Phong'),
('Le Van Cuong', '0903333333', 'cuong.le@email.com', 'Da Nang'),
('Pham Thi Dung', '0904444444', 'dung.pham@email.com', 'Ha Noi'),
('Hoang Van Em', '0905555555', 'em.hoang@email.com', 'Can Tho'),
('Do Thi Hoa', '0906666666', 'hoa.do@email.com', 'TP HCM'),
('Vu Van Giang', '0907777777', 'giang.vu@email.com', 'Ha Noi'),
('Bui Thi Hang', '0908888888', 'hang.bui@email.com', 'Nghe An'),
('Ngo Van Hung', '0909999999', 'hung.ngo@email.com', 'Thanh Hoa'),
('Trinh Thi Khoi', '0910000000', 'khoi.trinh@email.com', 'TP HCM');

-- Thêm dữ liệu vào bảng Books
INSERT INTO Books (book_title, author, category, price)
 VALUES('Nha Gia Kim', 'Paulo Coelho', 'Van Hoc', 150000),
('Dac Nhan Tam', 'Dale Carnegie', 'Ky Nang', 120000),
('Tuoi Tre Dang Gia Bao Nhieu', 'Rosie Nguyen', 'Ky Nang', 100000),
('Harry Potter', 'J.K. Rowling', 'Van Hoc', 250000),
('Cha Giau Cha Ngheo', 'Robert Kiyosaki', 'Kinh Te', 180000),
('Code Dao Ky Su', 'Pham Huy Hoang', 'Cong Nghe', 130000),
('Toi Thay Hoa Vang Tren Co Xanh', 'Nguyen Nhat Anh', 'Van Hoc', 110000),
('Clean Code', 'Robert C. Martin', 'Cong Nghe', 300000),
('Giai Thich Ngu Phap', 'Mai Lan Huong', 'Giao Duc', 90000),
('Mat Biec', 'Nguyen Nhat Anh', 'Van Hoc', 100000);

-- Thêm dữ liệu vào bảng BorrowRecords
INSERT INTO BorrowRecords (reader_id, book_id, borrow_date, return_date) 
VALUES(1, 1, '2024-01-05', '2024-01-12'),
(2, 2, '2024-01-10', '2024-01-17'),
(3, 3, '2024-02-01', '2024-02-08'),
(4, 4, '2024-02-15', '2024-02-22'),
(5, 5, '2024-03-01', '2024-03-08'),
(6, 6, '2024-03-10', '2024-03-17'),
(7, 7, '2024-04-01', '2024-04-08'),
(8, 8, '2024-04-15', '2024-04-22'),
(9, 9, '2024-05-01', '2024-05-08'),
(10, 10, '2023-12-01', '2023-12-08');

-- Cau 3  Cập nhật dữ liệu
SET SQL_SAFE_UPDATES = 0;

-- Cập nhật giá sách "Nha Gia Kim"
UPDATE Books 
SET price = 170000 
WHERE book_title = 'Nha Gia Kim';

-- Cập nhật ngày trả của phiếu mượn có borrow_id = 1
UPDATE BorrowRecords 
SET return_date = '2024-01-20' 
WHERE borrow_id = 1;

-- Câu 4: Xóa dữ liệu

-- Xóa các phiếu mượn năm 2023
DELETE FROM BorrowRecords 
WHERE YEAR(borrow_date) = 2023;

-- Xóa sách "Mat Biec"
DELETE FROM Books 
WHERE book_title = 'Mat Biec';

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản


-- Danh sách bạn đọc ở Hà Nội
SELECT * 
FROM Readers 
WHERE address = 'Ha Noi';

-- Danh sách sách thể loại Văn Học
SELECT * 
FROM Books 
WHERE category = 'Van Hoc';

-- Sách có giá từ 100,000 đến 200,000
SELECT * 
FROM Books 
WHERE price BETWEEN 100000 AND 200000;

-- Sách có tên chứa "Code"
SELECT * 
FROM Books 
WHERE book_title LIKE '%Code%';

-- 3 bạn đọc đăng ký sớm nhất
SELECT * 
FROM Readers 
ORDER BY reader_id ASC 
LIMIT 3;

-- Câu 6: Truy vấn nhiều bảng

-- Danh sách tên bạn đọc, tên sách, ngày mượn
SELECT r.reader_name, b.book_title, br.borrow_date
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id;

-- Tên sách và tác giả mà "Nguyen Van An" đã mượn
SELECT b.book_title, b.author
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id
WHERE r.reader_name = 'Nguyen Van An';

-- Tên bạn đọc và tên sách có ngày mượn sau '2024-03-01'
SELECT r.reader_name, b.book_title
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id
WHERE br.borrow_date > '2024-03-01';

-- Sách thể loại "Cong Nghe" và tên bạn đọc đang mượn
SELECT b.book_title, r.reader_name
FROM BorrowRecords br
JOIN Readers r ON br.reader_id = r.reader_id
JOIN Books b ON br.book_id = b.book_id
WHERE b.category = 'Cong Nghe';
-- Câu 7: Truy vấn gom nhóm

-- Thống kê số lượng bạn đọc theo địa chỉ
SELECT address, COUNT(*) AS so_luong
FROM Readers
GROUP BY address;

-- Thống kê số lượng sách theo thể loại
SELECT category, COUNT(*) AS so_luong
FROM Books
GROUP BY category;

-- Thể loại có số lượng sách >= 2
SELECT category, COUNT(*) AS so_luong
FROM Books
GROUP BY category
HAVING COUNT(*) >= 2;