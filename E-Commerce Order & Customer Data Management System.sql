
 ############-------------     E-Commerce Order & Customer Data Management System -------------------------################

create database pointer;
use pointer;
-- 1. Customers
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NULL,
    city VARCHAR(60) NOT NULL,
    registration_date DATE NOT NULL
);

-- 2. Products
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(60) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL
);

-- 3. Orders
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL,
    order_status VARCHAR(30) NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 4. Order_Items
CREATE TABLE Order_Items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- 5. Payments
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATETIME NULL,
    payment_mode VARCHAR(30) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- 6. Delivery
CREATE TABLE Delivery (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    delivery_date DATETIME NULL,
    delivery_status VARCHAR(30) NOT NULL,
    CONSTRAINT fk_delivery_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

SET FOREIGN_KEY_CHECKS = 0;

-- ==========================================
-- CUSTOMERS (52 records, including NULLs & duplicates)
-- ==========================================
INSERT INTO Customers (customer_id, customer_name, email, city, registration_date) VALUES
(1, 'Aarav Sharma', 'aarav.sharma@example.com', 'Chennai', '2025-01-10'),
(2, 'Diya Nair', 'diya.nair@example.com', 'Bengaluru', '2025-01-14'),
(3, 'Rohan Verma', 'rohan.verma@example.com', 'Hyderabad', '2025-01-19'),
(4, 'Ananya Iyer', 'ananya.iyer@example.com', 'Chennai', '2025-01-25'),
(5, 'Vikram Patel', 'vikram.patel@example.com', 'Mumbai', '2025-02-02'),
(6, 'Sneha Reddy', 'sneha.reddy@example.com', 'Hyderabad', '2025-02-05'),
(7, 'Karthik Menon', 'karthik.menon@example.com', 'Kochi', '2025-02-09'),
(8, 'Pooja Kulkarni', 'pooja.kulkarni@example.com', 'Pune', '2025-02-12'),
(9, 'Arjun Mehta', 'arjun.mehta@example.com', 'Delhi', '2025-02-15'),
(10, 'Meera Krishnan', NULL, 'Chennai', '2025-02-18'),
(11, 'Siddharth Rao', 'siddharth.rao@example.com', 'Bengaluru', '2025-02-20'),
(12, 'Nandini Joshi', 'nandini.joshi@example.com', 'Pune', '2025-02-24'),
(13, 'Aditya Chatterjee', 'aditya.c@example.com', 'Kolkata', '2025-02-28'),
(14, 'Kavya Sundaram', 'kavya.sundaram@example.com', 'Coimbatore', '2025-03-03'),
(15, 'Pranav Desai', 'pranav.desai@example.com', 'Ahmedabad', '2025-03-06'),
(16, 'Divya Hegde', 'divya.hegde@example.com', 'Bengaluru', '2025-03-10'),
(17, 'Harsh Vardhan', 'harsh.vardhan@example.com', 'Jaipur', '2025-03-12'),
(18, 'Shruti Pillai', 'shruti.pillai@example.com', 'Chennai', '2025-03-15'),
(19, 'Nikhil Bansal', 'nikhil.bansal@example.com', 'Delhi', '2025-03-18'),
(20, 'Ishita Sen', NULL, 'Kolkata', '2025-03-21'),
(21, 'Manish Tiwari', 'manish.tiwari@example.com', 'Lucknow', '2025-03-25'),
(22, 'Swati Dubey', 'swati.dubey@example.com', 'Indore', '2025-03-28'),
(23, 'Varun Kapoor', 'varun.kapoor@example.com', 'Chandigarh', '2025-04-01'),
(24, 'Ritu Choudhary', 'ritu.choudhary@example.com', 'Jaipur', '2025-04-04'),
(25, 'Gautam Bose', 'gautam.bose@example.com', 'Kolkata', '2025-04-07'),
(26, 'Preeti Agarwal', 'preeti.agarwal@example.com', 'Delhi', '2025-04-10'),
(27, 'Suresh Babu', 'suresh.babu@example.com', 'Madurai', '2025-04-12'),
(28, 'Lakshmi Narayanan', 'lakshmi.n@example.com', 'Thanjavur', '2025-04-15'),
(29, 'Deepak Yadav', 'deepak.yadav@example.com', 'Gurugram', '2025-04-18'),
(30, 'Anjali Pathak', 'anjali.pathak@example.com', 'Bhopal', '2025-04-20'),
(31, 'Rakesh Shetty', 'rakesh.shetty@example.com', 'Mangaluru', '2025-04-23'),
(32, 'Neha Gupta', 'neha.gupta@example.com', 'Noida', '2025-04-26'),
(33, 'Tarun Malhotra', 'tarun.malhotra@example.com', 'Delhi', '2025-04-29'),
(34, 'Bhavana Gowda', 'bhavana.gowda@example.com', 'Mysuru', '2025-05-02'),
(35, 'Ajay Singh', 'ajay.singh@example.com', 'Varanasi', '2025-05-05'),
(36, 'Pallavi Mishra', 'pallavi.mishra@example.com', 'Patna', '2025-05-08'),
(37, 'Kiran Kumar', 'kiran.kumar@example.com', 'Vijayawada', '2025-05-11'),
(38, 'Santhosh Raj', 'santhosh.raj@example.com', 'Trichy', '2025-05-14'),
(39, 'Revathi Mohan', 'revathi.mohan@example.com', 'Salem', '2025-05-17'),
(40, 'Ashwin Nambiar', 'ashwin.nambiar@example.com', 'Kozhikode', '2025-05-20'),
(41, 'Gayathri Balaji', 'gayathri.balaji@example.com', 'Chennai', '2025-05-22'),
(42, 'Vivek Trivedi', 'vivek.trivedi@example.com', 'Surat', '2025-05-25'),
(43, 'Monica Shah', 'monica.shah@example.com', 'Mumbai', '2025-05-28'),
(44, 'Naveen Prasad', 'naveen.prasad@example.com', 'Bengaluru', '2025-06-01'),
(45, 'Keerthana S', 'keerthana.s@example.com', 'Erode', '2025-06-04'),
(46, 'Abhishek Jha', 'abhishek.jha@example.com', 'Ranchi', '2025-06-07'),
(47, 'Sonali Kulkarni', 'sonali.kulkarni@example.com', 'Nagpur', '2025-06-10'),
(48, 'Praveen Varma', 'praveen.varma@example.com', 'Visakhapatnam', '2025-06-13'),
(49, 'Harini Natarajan', NULL, 'Chennai', '2025-06-15'),
(50, 'Raghavendra Joshi', 'raghav.joshi@example.com', 'Hubballi', '2025-06-18'),
-- Duplicate emails for testing
(51, 'Aarav S. Duplicate', 'aarav.sharma@example.com', 'Chennai', '2025-06-20'),
(52, 'Diya N. Duplicate', 'diya.nair@example.com', 'Bengaluru', '2025-06-22');

select * from customers;

-- ==========================================
-- PRODUCTS (32 records, including negative stock)
-- ==========================================
INSERT INTO Products (product_id, product_name, category, price, stock_quantity) VALUES
(1, 'Wireless Noise-Cancelling Headphones', 'Electronics', 5999.00, 45),
(2, 'Mechanical Gaming Keyboard', 'Electronics', 3499.00, 60),
(3, 'USB-C Fast Charger 65W', 'Electronics', 1499.00, 120),
(4, 'Smart Fitness Band', 'Wearables', 2499.00, 80),
(5, 'Ergonomic Wireless Mouse', 'Electronics', 1299.00, 95),
(6, '27-inch IPS Monitor', 'Electronics', 15499.00, 25),
(7, 'Portable SSD 1TB', 'Storage', 7499.00, 40),
(8, 'Cotton Crew-Neck T-Shirt', 'Apparel', 599.00, 200),
(9, 'Slim Fit Chino Trousers', 'Apparel', 1499.00, 85),
(10, 'Running Sneakers', 'Footwear', 2799.00, 50),
(11, 'Insulated Stainless Steel Bottle', 'Home & Kitchen', 799.00, 150),
(12, 'Ceramic Coffee Mug Set (4 pcs)', 'Home & Kitchen', 999.00, 70),
(13, 'Air Fryer 4.5L', 'Appliances', 4999.00, 30),
(14, 'Electric Kettle 1.5L', 'Appliances', 1199.00, 65),
(15, 'Yoga Mat 6mm', 'Fitness', 899.00, 90),
(16, 'Adjustable Dumbbell Pair 10kg', 'Fitness', 2999.00, 35),
(17, 'Laptop Backpack 15.6 inch', 'Accessories', 1599.00, 75),
(18, 'Polarized Sunglasses', 'Accessories', 1099.00, 55),
(19, 'Hardbound Notebook Pack (3)', 'Stationery', 499.00, 180),
(20, 'Desk LED Lamp', 'Home & Kitchen', 1399.00, 42),
(21, 'Bluetooth Party Speaker', 'Electronics', 4299.00, 28),
(22, 'Action Camera 4K', 'Electronics', 8999.00, 18),
(23, 'Denim Jacket', 'Apparel', 2299.00, 32),
(24, 'Casual Slides', 'Footwear', 699.00, 110),
(25, 'Microfiber Bath Towel Set', 'Home & Kitchen', 1299.00, 60),
(26, 'Tabletop Vacuum Cleaner', 'Appliances', 1899.00, 38),
(27, 'Resistance Bands Set', 'Fitness', 649.00, 100),
(28, 'Leather Card Wallet', 'Accessories', 799.00, 88),
(29, 'Fountain Pen Gift Set', 'Stationery', 949.00, 50),
(30, 'Webcam Full HD 1080p', 'Electronics', 2199.00, 48),
-- Negative stock test cases
(31, 'Limited Edition Smart Watch', 'Wearables', 6999.00, -5),
(32, 'Cordless Handheld Blender', 'Appliances', 1799.00, -2);

-- ==========================================
-- ORDERS (105 records across Jan-Nov 2026)
-- Includes mismatched total_amount, invalid customer_id, and order without items
-- ==========================================
INSERT INTO Orders (order_id, customer_id, order_date, order_status, total_amount) VALUES
(1, 1, '2026-01-05 10:15:00', 'Delivered', 7498.00),
(2, 2, '2026-01-08 14:20:00', 'Delivered', 3499.00),
(3, 3, '2026-01-12 11:05:00', 'Delivered', 2998.00),
(4, 4, '2026-01-15 16:45:00', 'Delivered', 15499.00),
(5, 5, '2026-01-18 09:30:00', 'Cancelled', 4999.00),
(6, 6, '2026-01-21 19:10:00', 'Delivered', 2598.00),
(7, 7, '2026-01-24 13:00:00', 'Delivered', 7499.00),
(8, 8, '2026-01-27 17:25:00', 'Delivered', 1798.00),
(9, 1, '2026-02-02 12:10:00', 'Delivered', 2799.00),
(10, 9, '2026-02-05 15:40:00', 'Delivered', 4299.00),
(11, 11, '2026-02-08 10:50:00', 'Delivered', 2398.00),
(12, 12, '2026-02-11 18:15:00', 'Delivered', 8999.00),
(13, 13, '2026-02-14 11:30:00', 'Pending', 1599.00),
(14, 14, '2026-02-17 14:05:00', 'Delivered', 2999.00),
(15, 15, '2026-02-20 16:20:00', 'Cancelled', 6999.00),
(16, 16, '2026-02-23 09:45:00', 'Delivered', 2198.00),
(17, 2, '2026-02-26 20:00:00', 'Delivered', 1399.00),
(18, 17, '2026-03-01 10:10:00', 'Delivered', 5999.00),
(19, 18, '2026-03-04 13:35:00', 'Delivered', 1998.00),
(20, 19, '2026-03-07 17:50:00', 'Shipped', 3499.00),
(21, 21, '2026-03-10 12:25:00', 'Delivered', 2299.00),
(22, 22, '2026-03-13 15:15:00', 'Delivered', 1899.00),
(23, 23, '2026-03-16 11:40:00', 'Delivered', 2598.00),
(24, 24, '2026-03-19 16:05:00', 'Cancelled', 1499.00),
(25, 25, '2026-03-22 18:30:00', 'Delivered', 7499.00),
(26, 26, '2026-03-25 09:20:00', 'Delivered', 2199.00),
(27, 27, '2026-03-28 14:55:00', 'Delivered', 1298.00),
(28, 1, '2026-04-02 10:30:00', 'Delivered', 3499.00),
(29, 28, '2026-04-05 13:15:00', 'Delivered', 2999.00),
(30, 29, '2026-04-08 17:10:00', 'Delivered', 1599.00),
(31, 30, '2026-04-11 11:45:00', 'Pending', 4999.00),
(32, 31, '2026-04-14 15:30:00', 'Delivered', 1099.00),
(33, 32, '2026-04-17 19:05:00', 'Delivered', 4299.00),
(34, 33, '2026-04-20 09:50:00', 'Delivered', 2499.00),
(35, 34, '2026-04-23 12:40:00', 'Delivered', 2799.00),
(36, 35, '2026-04-26 16:15:00', 'Cancelled', 8999.00),
(37, 36, '2026-04-29 14:25:00', 'Delivered', 1948.00),
(38, 3, '2026-05-02 10:00:00', 'Delivered', 5999.00),
(39, 37, '2026-05-05 13:50:00', 'Delivered', 1199.00),
(40, 38, '2026-05-08 17:30:00', 'Delivered', 2299.00),
(41, 39, '2026-05-11 11:20:00', 'Delivered', 1499.00),
(42, 40, '2026-05-14 15:10:00', 'Shipped', 7499.00),
(43, 41, '2026-05-17 18:45:00', 'Delivered', 1598.00),
(44, 42, '2026-05-20 09:15:00', 'Delivered', 15499.00),
(45, 43, '2026-05-23 12:30:00', 'Delivered', 2199.00),
(46, 44, '2026-05-26 16:40:00', 'Delivered', 1899.00),
(47, 45, '2026-05-29 14:05:00', 'Cancelled', 3499.00),
(48, 4, '2026-06-02 10:20:00', 'Delivered', 2499.00),
(49, 46, '2026-06-05 13:10:00', 'Delivered', 2999.00),
(50, 47, '2026-06-08 17:00:00', 'Delivered', 1399.00),
(51, 48, '2026-06-11 11:30:00', 'Delivered', 4299.00),
(52, 50, '2026-06-14 15:45:00', 'Delivered', 1798.00),
(53, 1, '2026-06-17 19:20:00', 'Delivered', 1599.00),
(54, 2, '2026-06-20 09:40:00', 'Delivered', 8999.00),
(55, 6, '2026-06-23 12:55:00', 'Pending', 2799.00),
(56, 7, '2026-06-26 16:10:00', 'Delivered', 2199.00),
(57, 8, '2026-06-29 14:35:00', 'Delivered', 1998.00),
(58, 9, '2026-07-02 10:15:00', 'Delivered', 5999.00),
(59, 11, '2026-07-05 13:25:00', 'Delivered', 3499.00),
(60, 12, '2026-07-08 17:15:00', 'Delivered', 1499.00),
(61, 13, '2026-07-11 11:05:00', 'Delivered', 4999.00),
(62, 14, '2026-07-14 15:50:00', 'Cancelled', 15499.00),
(63, 16, '2026-07-17 18:30:00', 'Delivered', 1299.00),
(64, 17, '2026-07-20 09:25:00', 'Delivered', 2999.00),
(65, 18, '2026-07-23 12:15:00', 'Delivered', 2299.00),
(66, 19, '2026-07-26 16:00:00', 'Delivered', 1099.00),
(67, 21, '2026-07-29 14:20:00', 'Shipped', 7499.00),
(68, 22, '2026-08-02 10:45:00', 'Delivered', 2499.00),
(69, 23, '2026-08-05 13:30:00', 'Delivered', 1899.00),
(70, 24, '2026-08-08 17:40:00', 'Delivered', 2199.00),
(71, 25, '2026-08-11 11:15:00', 'Delivered', 1598.00),
(72, 26, '2026-08-14 15:20:00', 'Delivered', 4299.00),
(73, 27, '2026-08-17 19:00:00', 'Delivered', 2799.00),
(74, 28, '2026-08-20 09:35:00', 'Cancelled', 5999.00),
(75, 29, '2026-08-23 12:50:00', 'Delivered', 1399.00),
(76, 30, '2026-08-26 16:30:00', 'Delivered', 3499.00),
(77, 31, '2026-08-29 14:10:00', 'Delivered', 1499.00),
(78, 3, '2026-09-02 10:25:00', 'Delivered', 2999.00),
(79, 4, '2026-09-05 13:45:00', 'Delivered', 7499.00),
(80, 6, '2026-09-08 17:20:00', 'Delivered', 2199.00),
(81, 32, '2026-09-11 11:35:00', 'Pending', 4999.00),
(82, 33, '2026-09-14 15:05:00', 'Delivered', 1599.00),
(83, 34, '2026-09-17 18:10:00', 'Delivered', 2299.00),
(84, 35, '2026-09-20 09:55:00', 'Delivered', 1998.00),
(85, 36, '2026-09-23 12:20:00', 'Delivered', 8999.00),
(86, 37, '2026-09-26 16:50:00', 'Cancelled', 2499.00),
(87, 38, '2026-09-29 14:40:00', 'Delivered', 1299.00),
(88, 39, '2026-10-02 10:05:00', 'Delivered', 5999.00),
(89, 40, '2026-10-05 13:15:00', 'Delivered', 3499.00),
(90, 41, '2026-10-08 17:35:00', 'Delivered', 2799.00),
(91, 42, '2026-10-11 11:50:00', 'Shipped', 4299.00),
(92, 43, '2026-10-14 15:25:00', 'Delivered', 1899.00),
(93, 44, '2026-10-17 19:15:00', 'Delivered', 1499.00),
(94, 45, '2026-10-20 09:10:00', 'Delivered', 2999.00),
(95, 46, '2026-10-23 12:35:00', 'Delivered', 2199.00),
(96, 47, '2026-10-26 16:05:00', 'Delivered', 1598.00),
(97, 48, '2026-10-29 14:50:00', 'Cancelled', 7499.00),
(98, 50, '2026-11-02 10:30:00', 'Delivered', 15499.00),
(99, 1, '2026-11-05 13:40:00', 'Delivered', 2499.00),
(100, 2, '2026-11-08 17:05:00', 'Shipped', 3499.00),
-- Mismatched total_amount test cases (actual items sum differently)
(101, 3, '2026-11-10 11:15:00', 'Delivered', 9999.00),
(102, 4, '2026-11-12 15:30:00', 'Delivered', 500.00),
-- Order without matching customer (customer_id = 999)
(103, 999, '2026-11-14 10:00:00', 'Pending', 1499.00),
-- Orders with no Order_Items rows
(104, 5, '2026-11-15 12:00:00', 'Pending', 2499.00),
(105, 6, '2026-11-16 14:30:00', 'Pending', 1299.00);

-- ==========================================
-- ORDER_ITEMS (matches orders 1..102; 104 & 105 intentionally omitted)
-- ==========================================
INSERT INTO Order_Items (item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 1, 5999.00),
(2, 1, 3, 1, 1499.00),
(3, 2, 2, 1, 3499.00),
(4, 3, 3, 2, 1499.00),
(5, 4, 6, 1, 15499.00),
(6, 5, 13, 1, 4999.00),
(7, 6, 5, 2, 1299.00),
(8, 7, 7, 1, 7499.00),
(9, 8, 15, 2, 899.00),
(10, 9, 10, 1, 2799.00),
(11, 10, 21, 1, 4299.00),
(12, 11, 14, 2, 1199.00),
(13, 12, 22, 1, 8999.00),
(14, 13, 17, 1, 1599.00),
(15, 14, 16, 1, 2999.00),
(16, 15, 31, 1, 6999.00),
(17, 16, 18, 2, 1099.00),
(18, 17, 20, 1, 1399.00),
(19, 18, 1, 1, 5999.00),
(20, 19, 12, 2, 999.00),
(21, 20, 2, 1, 3499.00),
(22, 21, 23, 1, 2299.00),
(23, 22, 26, 1, 1899.00),
(24, 23, 25, 2, 1299.00),
(25, 24, 9, 1, 1499.00),
(26, 25, 7, 1, 7499.00),
(27, 26, 30, 1, 2199.00),
(28, 27, 27, 2, 649.00),
(29, 28, 2, 1, 3499.00),
(30, 29, 16, 1, 2999.00),
(31, 30, 17, 1, 1599.00),
(32, 31, 13, 1, 4999.00),
(33, 32, 18, 1, 1099.00),
(34, 33, 21, 1, 4299.00),
(35, 34, 4, 1, 2499.00),
(36, 35, 10, 1, 2799.00),
(37, 36, 22, 1, 8999.00),
(38, 37, 29, 2, 949.00),
(39, 38, 1, 1, 5999.00),
(40, 39, 14, 1, 1199.00),
(41, 40, 23, 1, 2299.00),
(42, 41, 9, 1, 1499.00),
(43, 42, 7, 1, 7499.00),
(44, 43, 28, 2, 799.00),
(45, 44, 6, 1, 15499.00),
(46, 45, 30, 1, 2199.00),
(47, 46, 26, 1, 1899.00),
(48, 47, 2, 1, 3499.00),
(49, 48, 4, 1, 2499.00),
(50, 49, 16, 1, 2999.00),
(51, 50, 20, 1, 1399.00),
(52, 51, 21, 1, 4299.00),
(53, 52, 32, 1, 1799.00),
(54, 53, 17, 1, 1599.00),
(55, 54, 22, 1, 8999.00),
(56, 55, 10, 1, 2799.00),
(57, 56, 30, 1, 2199.00),
(58, 57, 12, 2, 999.00),
(59, 58, 1, 1, 5999.00),
(60, 59, 2, 1, 3499.00),
(61, 60, 9, 1, 1499.00),
(62, 61, 13, 1, 4999.00),
(63, 62, 6, 1, 15499.00),
(64, 63, 5, 1, 1299.00),
(65, 64, 16, 1, 2999.00),
(66, 65, 23, 1, 2299.00),
(67, 66, 18, 1, 1099.00),
(68, 67, 7, 1, 7499.00),
(69, 68, 4, 1, 2499.00),
(70, 69, 26, 1, 1899.00),
(71, 70, 30, 1, 2199.00),
(72, 71, 28, 2, 799.00),
(73, 72, 21, 1, 4299.00),
(74, 73, 10, 1, 2799.00),
(75, 74, 1, 1, 5999.00),
(76, 75, 20, 1, 1399.00),
(77, 76, 2, 1, 3499.00),
(78, 77, 9, 1, 1499.00),
(79, 78, 16, 1, 2999.00),
(80, 79, 7, 1, 7499.00),
(81, 80, 30, 1, 2199.00),
(82, 81, 13, 1, 4999.00),
(83, 82, 17, 1, 1599.00),
(84, 83, 23, 1, 2299.00),
(85, 84, 12, 2, 999.00),
(86, 85, 22, 1, 8999.00),
(87, 86, 4, 1, 2499.00),
(88, 87, 5, 1, 1299.00),
(89, 88, 1, 1, 5999.00),
(90, 89, 2, 1, 3499.00),
(91, 90, 10, 1, 2799.00),
(92, 91, 21, 1, 4299.00),
(93, 92, 26, 1, 1899.00),
(94, 93, 9, 1, 1499.00),
(95, 94, 16, 1, 2999.00),
(96, 95, 30, 1, 2199.00),
(97, 96, 28, 2, 799.00),
(98, 97, 7, 1, 7499.00),
(99, 98, 6, 1, 15499.00),
(100, 99, 4, 1, 2499.00),
(101, 100, 2, 1, 3499.00),
-- Order 101 items sum to 3499.00, while Orders.total_amount = 9999.00
(102, 101, 2, 1, 3499.00),
-- Order 102 items sum to 5999.00, while Orders.total_amount = 500.00
(103, 102, 1, 1, 5999.00),
-- Order 103 item
(104, 103, 9, 1, 1499.00);

-- ==========================================
-- PAYMENTS (includes Failed, Refunded, and missing payment orders)
-- ==========================================
INSERT INTO Payments (payment_id, order_id, payment_date, payment_mode, payment_status) VALUES
(1, 1, '2026-01-05 10:25:00', 'UPI', 'Success'),
(2, 2, '2026-01-08 14:30:00', 'Debit Card', 'Success'),
(3, 3, '2026-01-12 11:15:00', 'Net Banking', 'Success'),
(4, 4, '2026-01-15 16:55:00', 'Credit Card', 'Success'),
(5, 5, '2026-01-18 09:40:00', 'UPI', 'Refunded'),
(6, 6, '2026-01-21 19:20:00', 'Debit Card', 'Success'),
(7, 7, '2026-01-24 13:10:00', 'Net Banking', 'Success'),
(8, 8, '2026-01-27 17:35:00', 'Credit Card', 'Success'),
(9, 9, '2026-02-02 12:20:00', 'UPI', 'Success'),
(10, 10, '2026-02-05 15:50:00', 'Debit Card', 'Success'),
(11, 11, '2026-02-08 11:00:00', 'Net Banking', 'Success'),
(12, 12, '2026-02-11 18:25:00', 'Credit Card', 'Success'),
(13, 13, NULL, 'UPI', 'Failed'),
(14, 14, '2026-02-17 14:15:00', 'Debit Card', 'Success'),
(15, 15, '2026-02-20 16:30:00', 'Credit Card', 'Refunded'),
(16, 103, NULL, 'UPI', 'Pending'),
(17, 104, NULL, 'Debit Card', 'Pending'),
(18, 105, NULL, 'Net Banking', 'Pending');
-- Orders 55 and 102 are intentionally omitted here so you can test missing payment records

-- ==========================================
-- DELIVERY (includes old Pending deliveries > 5 days for Task 6)
-- ==========================================
INSERT INTO Delivery (delivery_id, order_id, delivery_date, delivery_status) VALUES
(1, 1, '2026-01-08 10:15:00', 'Delivered'),
(2, 2, '2026-01-11 14:20:00', 'Delivered'),
(3, 3, '2026-01-15 11:05:00', 'Delivered'),
(4, 4, '2026-01-18 16:45:00', 'Delivered'),
(5, 5, NULL, 'Cancelled'),
(6, 6, '2026-01-24 19:10:00', 'Delivered'),
(7, 7, '2026-01-27 13:00:00', 'Delivered'),
(8, 8, '2026-01-30 17:25:00', 'Delivered'),
(9, 9, '2026-02-05 12:10:00', 'Delivered'),
(10, 10, '2026-02-08 15:40:00', 'Delivered'),
(11, 11, '2026-02-11 10:50:00', 'Delivered'),
(12, 12, '2026-02-14 18:15:00', 'Delivered'),
(13, 13, NULL, 'Pending'),
(14, 14, '2026-02-20 14:05:00', 'Delivered'),
(15, 15, NULL, 'Cancelled'),
(16, 55, NULL, 'Pending'),
(17, 102, '2026-11-15 15:30:00', 'Delivered'),
(18, 103, NULL, 'Pending'),
(19, 104, NULL, 'Pending'),
(20, 105, NULL, 'Pending');

SET FOREIGN_KEY_CHECKS = 1;


### Task 3: Data Cleaning & Validation
###  Identify duplicate customer email addresses.

select email, count(*) as duplicate_count 
from customers 
group by email
having count(*)>1;

### Identify orders without valid customer records.

select * from orders where order_id not in (select o.order_id from orders o inner join customers c on o.customer_id = 
c.customer_id);

### Find orders with missing payment details.

select * from orders;
select * from payments;

select o.order_id,o.order_status,o.total_amount, p.order_id, p.payment_id from orders o
left join payments p on o.order_id = p.order_id
where p.payment_id is null;


### Identify products with negative stock quantities.

select product_id, product_name, category, price, stock_quantity from products
where stock_quantity <0;

###  Find orders with incorrect total amounts.
select * from orders;
select * from order_items;

SELECT o.order_id,
       o.total_amount AS stored_amount,
       SUM(oi.quantity * oi.unit_price) AS actual_amount
FROM Orders o
INNER JOIN Order_Items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> SUM(oi.quantity * oi.unit_price);


WITH o_item AS (select order_id, sum(unit_price*quantity) s_unit_price from order_items group by order_id)
select o.*, ot.s_unit_price from orders o 
inner join 
o_item ot 
on o.order_id=ot.order_id 
WHERE o.total_amount <> ot.s_unit_price;


## Identify customers with missing email addresses.

SELECT customer_id, customer_name, email
FROM Customers
WHERE email IS NULL;

### Task 4:  SQL Transformations

### Calculate the total order amount for each customer.

select c.customer_id, c.customer_name, sum(total_amount) as total_order_amount
from customers c inner join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name;

### Categorize customers based on their total purchase amount

select c.customer_id, c.customer_name, sum(o.total_amount) as total_purchase_amount,
case 
    when sum(o.total_amount) < 5000 then 'Low'
    when sum(o.total_amount) >= 5000 then 'medium'
    end as customer_category
from customers c inner join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
order by total_purchase_amount desc;

### Calculate monthly sales.

select * from orders;

select DATE_FORMAT(order_date, '%b') as monthly_name , sum(total_amount) as monthly_sales
from orders
group by monthly_name;


## Find the top 5 selling products

SELECT p.product_id, p.product_name, SUM(o.quantity* unit_price) AS total_amount FROM products p
INNER JOIN order_items o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_amount DESC
LIMIT 5;

with o_items as (select product_id, sum(quantity*unit_price) as total_amount from order_items group by product_id),
p_products as (select o.product_id, p.product_name, o.total_amount, dense_rank () over (order by o.total_amount desc) as rnk_total from
o_items o left join products p on o.product_id=p.product_id)

select product_id, product_name, total_amount, rnk_total from p_products where rnk_total<=5;

select * from order_items;

## Calculate product-wise revenue

SELECT p.product_id, p.product_name, SUM(o.quantity * o.unit_price) AS product_revenue FROM products p
left join order_items o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY product_revenue DESC;


## Identify customers who have never placed an order.


SELECT c.customer_id, c.customer_name
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

### Find customers who placed more than 3 orders.

SELECT c.customer_id, c.customer_name
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
    group by c.customer_id, customer_name 
    having count(o.order_id)>3;
    
## Calculate the average order value
select * from orders;
select avg(total_amount)as average_order_value
from orders;


### Task 5:  Advanced SQL

### Use CTE to calculate customer purchase summaries.

select * from customers;
select * from orders;

 
with customer_purchase_summary as (select customer_id, sum(total_amount) as total_purchase_summary , count(order_id) as order_count
from orders group by customer_id)
select c.customer_id, c.customer_name, ps.total_purchase_summary, ps.order_count from customers c inner join customer_purchase_summary ps
on c.customer_id = ps.customer_id;


### Use Recursive CTE to generate date sequences.

WITH RECURSIVE date_sequence AS (
    -- Starting date
    SELECT DATE('2026-12-01') AS dates

    UNION ALL

    -- Generate next date
    SELECT DATE_ADD(dates, INTERVAL 1 DAY)
    FROM date_sequence
    WHERE dates < '2026-12-10'
)
SELECT dates
FROM date_sequence;

WITH RECURSIVE calendar AS (
    SELECT DATE('2026-10-01') AS calendar_date
    UNION ALL
    SELECT DATE_ADD(calendar_date, INTERVAL 1 DAY) FROM calendar 
    WHERE calendar_date <'2026-11-30'
)
SELECT c.calendar_date AS sales_date, COUNT(o.order_id) AS orders, IFNULL(SUM(o.total_amount),0) AS sales
FROM calendar c
LEFT JOIN Orders o ON DATE(o.order_date) = c.calendar_date AND o.order_status <> 'Cancelled'
GROUP BY c.calendar_date ORDER BY c.calendar_date;

### Use Window Functions to rank products based on revenue.

with o_items as (select product_id, sum(quantity*unit_price) as total_revenue from order_items group by product_id),
p_products as (select o.product_id, p.product_name, o.total_revenue, dense_rank () over (order by o.total_revenue desc) 
as rnk_total from
o_items o left join products p on o.product_id=p.product_id)
select product_id, product_name, total_revenue, rnk_total from p_products;

### Use CASE WHEN to categorize orders.

select c.customer_id, c.customer_name, sum(o.total_amount) as total_purchase_amount,
case 
    when sum(o.total_amount) < 5000 then 'Low'
    when sum(o.total_amount) >= 5000 then 'medium'
    end as customer_category
from customers c inner join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
order by total_purchase_amount desc;

### Use Stored Procedures to insert and update orders.

Delimiter //
CREATE procedure insert_Orders (
    o_order_id INT ,
    o_customer_id INT,
    o_order_date DATETIME ,
    o_order_status VARCHAR(30),
    o_total_amount DECIMAL(10, 2)
    )
    begin insert into orders(order_id, customer_id, order_date, order_status, total_amount) values (o_order_id,o_customer_id,
    o_order_date, o_order_status, o_total_amount);
    end //
    CALL insert_orders(
    106,
    1,
    '2026-12-06 18:31:00',
    'Pending',
    2999.00
);

update procedure------
DELIMITER //

CREATE PROCEDURE update_order(
	o_order_id INT ,
    o_total_amount DECIMAL(10, 2)
)
BEGIN
    UPDATE orders
    SET total_amount = o_total_amount
    WHERE order_id= o_order_id;
END //
call update_order(106, 5999.00);



select * from orders;




### Create Triggers to maintain product stock after an order.

DELIMITER //

CREATE TRIGGER trg_after_order_item_insert
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (106, 1, 2, 5999.00);

Select * from order_items;

select * from products;

## Use Transactions to manage order and payment operations.

START TRANSACTION;

-- 1. Insert the order
INSERT INTO orders (order_id, customer_id, order_date, order_status, total_amount)
VALUES (108, 1, '2026-12-06 19:23:00', 'Confirmed', 5999.00);

-- 2. Insert order item (if your stock trigger runs on order_items)
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (108, 1, 1, 5999.00);

-- 3. Record the payment for that order
INSERT INTO payments (order_id, payment_date,payment_mode , payment_status)
VALUES (108, '2026-12-06 19:23:00', 'UPI', 'Completed');

-- Commit all changes together if everything succeeded
COMMIT;

select * from payments;

### Use Indexes to improve query performance.



create index idx_pay on payments(order_id, payment_id,payment_mode);
show index in payments;
CREATE INDEX idx_order_date
ON Orders(order_date);
create index idx_payment_id on payments(payment_id);
show index in payments;
show index from payments;
select * from payments where payment_mode = 'UPI';

### Use EXPLAIN to analyze query execution plans

EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;


### Task:6  Data Engineering Scenarios

### A customer places an order but payment fails. Identify such orders.

select * from payments;
select * from orders;
select * from payments where payment_status='Failed';

select p.payment_id,p.order_id, p.payment_mode,p.payment_status, o.order_status,o.order_id from payments p inner join 
orders o on p.order_id = o.order_id 
where p.payment_status = 'Failed';

### An order is cancelled after payment. Identify refund-related records.

select * from orders;
select * from payments;
select * from customers;
SELECT o.order_id, o.customer_id, c.customer_name, o.order_date, o.order_status, o.total_amount,
    p.payment_id, p.payment_mode, p.payment_status, p.payment_date
FROM Orders o
INNER JOIN Payments p ON o.order_id = p.order_id
LEFT JOIN Customers c ON o.customer_id = c.customer_id
WHERE o.order_status = ('Cancelled')
AND p.payment_status = ('Refunded');
  
### Product stock becomes negative. Find and correct the issue.
select * from products;
  
 select * from products
 where stock_quantity <=0;
 
UPDATE Products
SET stock_quantity = 0
WHERE product_id = 31;


UPDATE Products
SET stock_quantity = ABS(stock_quantity)
WHERE stock_quantity < 0;
 
 ### An order total does not match the order items. Identify mismatches.
 select * from orders;
 select * from order_items;
 
 SELECT 
    o.order_id,
    o.total_amount,
    SUM(oi.quantity * oi.unit_price) AS actual_amount
FROM Orders o
INNER JOIN Order_Items oi
ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> SUM(oi.quantity * oi.unit_price);
 
 
 
 ### A customer email is duplicated. Identify duplicate records.

select * from customers;
select email, customer_id, customer_name, city, registration_date, count(*) as duplicate_count 
from customers 
group by email, customer_id, customer_name, city, registration_date
having count(*)>1;

select * from customers where email in (select email from customers 
group by email having count(*) > 1);

WITH Count_Duplicate AS(
SELECT customer_id, customer_name, email, city, registration_date,
    COUNT(*) OVER (PARTITION BY email) AS email_count
    FROM Customers
    WHERE email IS NOT NULL
) 
SELECT 
    customer_id, customer_name, email, city, registration_date
FROM Count_Duplicate
WHERE email_count > 1
ORDER BY email, customer_id;



### A delivery is pending for more than 5 days. Identify delayed deliveries.

select * from delivery;
select * from orders;


SELECT o.order_id, o.order_date, d.delivery_id, d.delivery_date, d.delivery_status, 
DATEDIFF(CURDATE(), o.order_date) AS pending_days FROM Orders o INNER JOIN Delivery d ON o.order_id = d.order_id
WHERE d.delivery_status = 'Pending'
AND DATEDIFF(CURDATE(), o.order_date) > 5;

### Find orders that exist without corresponding order items.

select * from orders;
select * from order_items;

select * from orders o where not exists (select * from order_items oi where o.order_id = oi.order_id);

SELECT 
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status,
    o.total_amount
FROM Orders o
LEFT JOIN Order_Items oi 
    ON o.order_id = oi.order_id
    WHERE oi.item_id IS NULL;

### Identify incomplete transactions and maintain data consistency.

select * from orders;
select * from payments;

SELECT o.order_id, o.order_status, p.payment_id, p.payment_status from  Orders o INNER JOIN Payments p
ON o.order_id = p.order_id
WHERE p.payment_status in ('Pending', 'Failed');

























   



















