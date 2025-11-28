-- Bai thi cuoi mon --
-- Viết lệnh tạo một CSDL mới tên là CarRentalDB và sử dụng nó --

create database CarRentalDB;
use CarRentalDB;

-- cau 1 --
-- Tao bang Customers --

create table Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255)
);

-- Tao bang Cars --

create table Cars (
car_id INT AUTO_INCREMENT PRIMARY KEY,
    model VARCHAR(100),
    brand VARCHAR(50),
    daily_rate DECIMAL(10,2),
    status VARCHAR(20) 
);

-- Tao bang Rentals --

create table Rentals (
rental_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    car_id INT,
    rental_date DATE,
    return_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (car_id) REFERENCES Cars(car_id)
);

-- cau 2 --
-- Them du lieu vao bang Customers -- 
 
	insert into Customers (customer_name, email, phone, address)
	values
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'Quang Ninh'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Nghe An'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'TP HCM');

-- Them du lieu vao bang cars --

	insert into Cars (model, brand, daily_rate, status) 
    values
('Toyota Vios', 'Toyota', 800000, 'Rented'),
('Honda City', 'Honda', 850000, 'Rented'),
('Mazda 3', 'Mazda', 900000, 'Rented'),
('Hyundai Accent', 'Hyundai', 750000, 'Rented'),
('Kia Cerato', 'Kia', 800000, 'Rented'),
('VinFast Lux A', 'VinFast', 1200000, 'Rented'),
('Toyota Camry', 'Toyota', 1500000, 'Rented'),
('Mercedes C300', 'Mercedes', 2500000, 'Rented'),
('Ford Ranger', 'Ford', 1000000, 'Rented'),
('Kia Morning', 'Kia', 500000, 'Maintenance');

-- Them du lieu vao bang rentals -- 

	insert into Rentals (customer_id, car_id, rental_date, return_date) 
	values
(1, 1, '2024-01-10', '2024-01-12'),
(2, 2, '2024-01-11', '2024-01-13'),
(3, 3, '2024-01-12', '2024-01-15'),
(4, 4, '2024-01-13', '2024-01-16'),
(5, 5, '2024-01-14', '2024-01-18'),
(6, 6, '2024-01-15', '2024-01-20'),
(7, 7, '2024-01-16', '2024-01-22'),
(8, 8, '2024-01-17', '2024-01-25'),
(9, 9, '2024-01-18', '2024-01-28'),
(10, 10, '2023-12-01', '2023-12-05');

-- cau 3 cap nhat du lieu -- 
-- Cập nhật giá thuê theo ngày (daily_rate) của xe "Toyota Camry" thành 1600000 --

	set SQL_safe_updates = 0;
	update Cars
	set daily_rate = 1600000
	where model = 'Toyota Camry'; 

-- Cập nhật ngày trả xe (return_date) của hợp đồng có rental_id = 1 thành '2024-01-15' --

	update Rentals
	set return_date = '2024-01-15'
	where rental_id = 1;
    
-- cau 4 cap nhat du lieu -- 
-- Xoa cac hop dong thue trong Rentals ngay bat dau thue(rental_date) truoc ngay '2024-01-01'

	delete 
	from Rentals
	where rental_date < '2024-01-01';
    
-- Xoa xe co ten mau (model) la "Kia Morning" khoi bang Cars --
    
	delete 
	from Cars
	where model = 'Kia Morning';

-- cau 5 truy van co ban --
-- Lấy ra danh sách các xe thuộc hãng (brand) là "Toyota" --

	select * 
	from Cars
	where brand = 'Toyota';

-- Lấy ra danh sách các khách hàng có địa chỉ (address) chứa chữ "Noi" --

	select * 
	from Customers
	where address like '%Noi%';

-- Lấy ra danh sách các xe có giá thuê (daily_rate) lớn hơn 1,000,000 --

	select * 
	from Cars
	where daily_rate > 1000000;

-- Lấy ra danh sách các xe sắp xếp theo giá thuê giảm dần --

	select * 
	from Cars
	order by daily_rate desc;

-- Lấy ra 5 hợp đồng thuê xe mới nhất --

	select * 
    from Rentals
	order by rental_date desc
	limit 5;
    
-- Cau 6 Truy van nhieu bang --
-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên mẫu xe (model), Giá thuê (daily_rate) và Ngày bắt đầu thuê (rental_date) --

	select c.customer_name, ca.model, ca.daily_rate, r.rental_date
	from Rentals r
	join Customers c on r.customer_id = c.customer_id
	join Cars ca on r.car_id = ca.car_id;

-- Lấy ra tên mẫu xe và hãng xe mà khách hàng "Nguyen Van An" đã thuê -- 

	select ca.model, ca.brand
	from Rentals r
	join Customers c on r.customer_id = c.customer_id
	join Cars ca on r.car_id = ca.car_id
	where c.customer_name = 'Nguyen Van An';

-- Hiển thị tên khách hàng và tên xe của những hợp đồng có ngày trả xe sau ngày '2024-01-20' --

	select c.customer_name, ca.model
	from Rentals r
	join Customers c on r.customer_id = c.customer_id
	join Cars ca on r.car_id = ca.car_id
	where r.return_date > '2024-01-20';

-- Hiển thị danh sách các xe thuộc hãng "Kia" và tên khách hàng đang thuê chúng --

	select ca.model, c.customer_name
	from Rentals r
	join Customers c on r.customer_id = c.customer_id
	join Cars ca on r.car_id = ca.car_id
	where ca.brand = 'Kia';
    SELECT AVG(daily_rate) AS avg_daily_rate
	FROM Cars;
    
-- Cau 7 truy van gom nhom --
-- Thống kê số lượng xe của mỗi hãng (brand) --

	select brand, count(*) as total_cars
	from Cars
	group by brand;
    
-- Tính giá thuê trung bình (daily_rate) của tất cả các xe trong hệ thống -- 
    
    select 
    avg(daily_rate) as avg_daily_rate
	from Cars;
    
-- bai lam cua em da het !! -- 

