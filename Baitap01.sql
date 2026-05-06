CREATE DATABASE IF NOT EXISTS dashboard_demo;

USE dashboard_demo;

DROP TABLE IF EXISTS bookings;

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(100),
    total_price DECIMAL(10,2),
    status VARCHAR(50)
);

INSERT INTO bookings (city, total_price, status)
VALUES
('Đà Nẵng', 2.00, 'COMPLETED'),
('Đà Nẵng', 3.00, 'COMPLETED'),
('Nha Trang', 1.00, 'PENDING'),
('Hà Nội', 5.00, 'COMPLETED'),
('Hồ Chí Minh', 8.00, 'COMPLETED');

/*

LỖI:

SUM(total_price) là aggregate function
nhưng WHERE chạy trước GROUP BY

SELECT city,
       SUM(total_price) AS revenue
FROM bookings
WHERE status = 'COMPLETED'
  AND SUM(total_price) > 0
GROUP BY city;

*/

/*

EXECUTION ORDER

1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT
6. ORDER BY

WHERE chạy trước GROUP BY
=> SUM() chưa tồn tại
=> Database báo lỗi

*/

SELECT city,
       SUM(total_price) AS revenue
FROM bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

/*

KẾT QUẢ

Đà Nẵng      5.00
Hà Nội       5.00
Hồ Chí Minh  8.00

*/

/*

SAI

SELECT city,
       COUNT(*) AS total_booking
FROM bookings
WHERE COUNT(*) > 1
GROUP BY city;

*/

/*

ĐÚNG

*/

SELECT city,
       COUNT(*) AS total_booking
FROM bookings
GROUP BY city
HAVING COUNT(*) > 1;

/*

WHERE  = Row Filtering
HAVING = Group Filtering

*/