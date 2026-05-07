CREATE DATABASE IF NOT EXISTS ss07_bai01;
USE ss07_bai01;

CREATE TABLE courses (
	cou_id INT AUTO_INCREMENT PRIMARY KEY,
    cou_title VARCHAR(100) NOT NULL,
    cou_price DECIMAL(15,2) NOT NULL CHECK (cou_price >= 0),
    instructor_id INT NOT NULL
);

INSERT INTO courses
VALUES (NULL, 'IELTS 6.5', 2500000, 5),
(NULL, 'TOEIC 750', 2500000, 5),
(NULL, 'Python Co Ban', 1500000, 2),
(NULL, 'Excel Nang Cao', 2500000, 3),
(NULL, 'Lap Trinh Web', 3000000, 4);

-- phan tich loi:
-- toan tu = chi so sanh duoc 1 gia tri voi 1 gia tri
-- hom qua ong A chi co 1 khoa nen subquery tra ve 1 gia tri => chay duoc
-- hom nay ong A them 2 khoa moi gia khac nhau
-- => subquery tra ve 2 gia tri => dung = khong biet lay cai nao => bao loi

-- code loi:
-- WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5)
-- = chi xu ly 1 ket qua, subquery tra ve nhieu => "Subquery returns more than 1 row"

-- fix: doi = thanh IN
-- IN chap nhan nhieu gia tri tu subquery
-- du ong A co bao nhieu khoa thi van chay duoc
SELECT cou_title AS title, cou_price AS price
FROM courses
WHERE cou_price IN (SELECT cou_price FROM courses WHERE instructor_id = 5);