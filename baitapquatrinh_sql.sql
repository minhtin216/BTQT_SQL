-- =====================================================================
-- BÀI TẬP SQL: EMPLOYEES & DEPARTMENTS
-- =====================================================================

-- ----------------------------------------------------------------
-- DỮ LIỆU GỐC
-- ----------------------------------------------------------------
CREATE TABLE departments(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Marketing'),
(4,'Finance');

CREATE TABLE employees(
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    salary DECIMAL(10,2),
    hire_date DATE,
    department_id INT,
    FOREIGN KEY(department_id) REFERENCES departments(department_id)
);

INSERT INTO employees VALUES
(1,'Nguyen Van An','Male',15000000,'2024-03-15',1),
(2,'Tran Thi Binh','Female',12000000,'2023-08-10',2),
(3,'Le Van Cuong','Male',18000000,'2025-01-20',1),
(4,'Pham Thi Dung','Female',14000000,'2022-11-01',3),
(5,'Hoang Van Em','Male',10000000,'2024-06-15',1),
(6,'Nguyen Thi Giang','Female',16000000,'2025-03-10',2),
(7,'Do Van Hung','Male',9000000,'2024-01-10',4),
(8,'Le Thi Hoa','Female',22000000,'2023-12-01',3),
(9,'Tran Van Khoa','Male',17000000,'2025-04-20',1),
(10,'Pham Thi Lan','Female',11000000,'2024-08-15',2);


-- =====================================================================
-- CÂU 1: Employee ID, Employee Name, Monthly Salary
-- =====================================================================
SELECT
    employee_id   AS "Employee ID",
    full_name     AS "Employee Name",
    salary        AS "Monthly Salary"
FROM employees;


-- =====================================================================
-- CÂU 2: Tên nhân viên + Lương năm (Annual Salary)
-- =====================================================================
SELECT
    full_name,
    salary * 12 AS "Annual Salary"
FROM employees;


-- =====================================================================
-- CÂU 3: Tên nhân viên + Ngày vào làm (alias Name, Start Date)
-- =====================================================================
SELECT
    full_name  AS "Name",
    hire_date  AS "Start Date"
FROM employees;


-- =====================================================================
-- CÂU 4: Tổng số nhân viên trong công ty
-- =====================================================================
SELECT COUNT(*) AS total_employee
FROM employees;


-- =====================================================================
-- CÂU 5: Tổng quỹ lương của công ty
-- =====================================================================
SELECT SUM(salary) AS total_salary
FROM employees;


-- =====================================================================
-- CÂU 6: Lương trung bình của công ty
-- =====================================================================
SELECT AVG(salary) AS average_salary
FROM employees;


-- =====================================================================
-- CÂU 7: Mức lương cao nhất
-- =====================================================================
SELECT MAX(salary) AS highest_salary
FROM employees;


-- =====================================================================
-- CÂU 8: Mức lương thấp nhất
-- =====================================================================
SELECT MIN(salary) AS lowest_salary
FROM employees;


-- =====================================================================
-- CÂU 9: Tổng hợp 5 chỉ số trong 1 dòng kết quả
-- =====================================================================
SELECT
    COUNT(*)     AS total_employee,
    SUM(salary)  AS total_salary,
    AVG(salary)  AS average_salary,
    MAX(salary)  AS highest_salary,
    MIN(salary)  AS lowest_salary
FROM employees;


-- =====================================================================
-- CÂU 10: Số lượng nhân viên của từng phòng ban
-- GROUP BY department_id -> mỗi phòng ban gộp thành 1 dòng
-- =====================================================================
SELECT
    department_id,
    COUNT(*) AS total_employee
FROM employees
GROUP BY department_id;


-- =====================================================================
-- CÂU 11: Tổng lương của từng phòng ban
-- =====================================================================
SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;


-- =====================================================================
-- CÂU 12: Lương trung bình của từng phòng ban
-- =====================================================================
SELECT
    department_id,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;


-- =====================================================================
-- CÂU 13: Lương cao nhất của từng phòng ban
-- =====================================================================
SELECT
    department_id,
    MAX(salary) AS highest_salary
FROM employees
GROUP BY department_id;


-- =====================================================================
-- CÂU 14: Lương thấp nhất của từng phòng ban
-- =====================================================================
SELECT
    department_id,
    MIN(salary) AS lowest_salary
FROM employees
GROUP BY department_id;


-- =====================================================================
-- CÂU 15: Phòng ban có từ 3 nhân viên trở lên
-- HAVING dùng để lọc SAU KHI đã GROUP BY (WHERE không lọc được vì
-- WHERE chạy trước khi dữ liệu được gộp nhóm, lúc đó COUNT(*) chưa tồn tại)
-- =====================================================================
SELECT
    department_id,
    COUNT(*) AS total_employee
FROM employees
GROUP BY department_id
HAVING COUNT(*) >= 3;


-- =====================================================================
-- CÂU 16: Phòng ban có tổng lương lớn hơn 35 triệu
-- =====================================================================
SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
HAVING SUM(salary) > 35000000;


-- =====================================================================
-- CÂU 17: Phòng ban có lương trung bình lớn hơn 14 triệu
-- =====================================================================
SELECT
    department_id,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 14000000;


-- =====================================================================
-- CÂU 18: Phòng ban có > 2 nhân viên VÀ tổng lương > 30 triệu
-- =====================================================================
SELECT
    department_id,
    COUNT(*)    AS total_employee,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2 AND SUM(salary) > 30000000;


-- =====================================================================
-- CÂU 19: Nhân viên có lương cao nhất
-- Dùng subquery (truy vấn con) để tìm CHÍNH XÁC dòng có lương = max
-- =====================================================================
SELECT *
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);


-- =====================================================================
-- CÂU 20: Nhân viên có lương thấp nhất
-- =====================================================================
SELECT *
FROM employees
WHERE salary = (SELECT MIN(salary) FROM employees);


-- =====================================================================
-- CÂU 21: Nhân viên có lương > lương trung bình công ty
-- =====================================================================
SELECT *
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);


-- =====================================================================
-- CÂU 22: Nhân viên có lương < lương trung bình công ty
-- =====================================================================
SELECT *
FROM employees
WHERE salary < (SELECT AVG(salary) FROM employees);


-- =====================================================================
-- CÂU 23: Nhân viên thuộc cùng phòng ban với "Nguyen Van An"
-- =====================================================================
SELECT *
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM employees
    WHERE full_name = 'Nguyen Van An'
);


-- =====================================================================
-- CÂU 24: Nhân viên có lương bằng mức lương cao nhất công ty
-- (Về bản chất giống Câu 19, viết lại để luyện cách diễn đạt khác)
-- =====================================================================
SELECT full_name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);


-- =====================================================================
-- CÂU 25: Tên nhân viên + Tên phòng ban
-- JOIN để "ghép" 2 bảng lại theo department_id
-- =====================================================================
SELECT
    e.full_name,
    d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id;


-- =====================================================================
-- CÂU 26: Tên nhân viên + Giới tính + Tên phòng ban
-- =====================================================================
SELECT
    e.full_name,
    e.gender,
    d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id;


-- =====================================================================
-- CÂU 27: Tên nhân viên + Lương + Tên phòng ban, sắp xếp lương giảm dần
-- =====================================================================
SELECT
    e.full_name,
    e.salary,
    d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY e.salary DESC;


-- =====================================================================
-- CÂU 28: Đếm số nhân viên theo TÊN phòng ban (không phải mã số)
-- Phải JOIN trước rồi mới GROUP BY theo department_name
-- =====================================================================
SELECT
    d.department_name,
    COUNT(*) AS total_employee
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;


-- =====================================================================
-- CÂU 29: Nhân viên có lương cao nhất TRONG TỪNG phòng ban
-- Subquery tương quan (correlated subquery): với MỖI nhân viên e,
-- so sánh lương của họ với MAX(salary) chỉ trong PHÒNG BAN của chính họ
-- (e2.department_id = e.department_id) -> không phải max toàn công ty
-- =====================================================================
SELECT
    e.full_name,
    e.salary,
    d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);


-- =====================================================================
-- CÂU 30: Phòng ban có lương trung bình CAO HƠN lương trung bình toàn công ty
-- HAVING so sánh với một subquery độc lập (không tương quan)
-- =====================================================================
SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > (SELECT AVG(salary) FROM employees);
