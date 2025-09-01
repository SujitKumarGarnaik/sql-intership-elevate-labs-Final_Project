create database retails;

use retails;


-- CREATING TABLES
create table customers(
  customer_id int auto_increment primary key,
  name varchar(30) not null,
  email varchar(30) unicode,
  phone varchar(15),
  address text
);


create table  products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL,
    category VARCHAR(50)
);

create table orders(
    order_id int auto_increment primary key,
    customer_id int,
    order_date datetime default current_timestamp,
    status varchar(30),
    foreign key (customer_id) references customers(customer_id)
);


create table order_items (
    order_item_id int auto_increment primary key,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

create table payments (
    payment_id int auto_increment primary key,
    order_id INT,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    status VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);



-- INSERTING DATA INTO TABLE

insert into customers (name, email, phone, address) values
('Ravi Kumar', 'ravi@example.com', '9876543210', 'Bangalore'),
('Sneha Patel', 'sneha@example.com', '9123456789', 'Mumbai'),
('Amit Sharma', 'amit.sharma@example.com', '9812345678', 'Delhi'),
('Priya Verma', 'priya.verma@example.com', '9988776655', 'Chennai'),
('Rahul Singh', 'rahul.singh@example.com', '9098765432', 'Kolkata'),
('Anjali Gupta', 'anjali.g@example.com', '9123987654', 'Pune'),
('Manoj Nair', 'manoj.nair@example.com', '9876123456', 'Hyderabad'),
('Neha Reddy', 'neha.reddy@example.com', '9345678123', 'Bangalore'),
('Arjun Mehta', 'arjun.mehta@example.com', '9786543210', 'Delhi'),
('Kavita Joshi', 'kavita.joshi@example.com', '9001234567', 'Jaipur'),
('Vikram Rao', 'vikram.rao@example.com', '9823456789', 'Ahmedabad'),
('Swati Desai', 'swati.desai@example.com', '9198765432', 'Surat'),
('Suresh Iyer', 'suresh.iyer@example.com', '9811223344', 'Chennai'),
('Pooja Kulkarni', 'pooja.k@example.com', '9345126789', 'Nagpur'),
('Deepak Yadav', 'deepak.y@example.com', '9887766554', 'Lucknow');




insert into  products (name, description, price, stock_quantity, category) values
('Laptop', 'Dell Inspiron 15', 55000, 20, 'Electronics'),
('Mobile', 'Samsung Galaxy S21', 65000, 15, 'Electronics'),
('Headphones', 'Sony WH-1000XM4', 25000, 40, 'Accessories'),
('Tablet', 'Apple iPad 9th Gen', 30000, 10, 'Electronics'),
('Smartwatch', 'Apple Watch SE', 28000, 25, 'Wearables'),
('Camera', 'Canon EOS 200D', 45000, 12, 'Electronics'),
('Shoes', 'Nike Air Zoom', 7000, 50, 'Fashion'),
('T-Shirt', 'Puma Cotton Tee', 1500, 60, 'Fashion'),
('Jeans', 'Levi’s Slim Fit', 3000, 40, 'Fashion'),
('Bag', 'American Tourister Backpack', 2500, 30, 'Accessories'),
('TV', 'Samsung 43 Inch Smart TV', 40000, 15, 'Electronics'),
('Microwave', 'LG 28L Convection', 15000, 20, 'Home Appliances'),
('Washing Machine', 'IFB Front Load 6kg', 30000, 18, 'Home Appliances'),
('Fridge', 'Whirlpool 265L Double Door', 35000, 22, 'Home Appliances'),
('Earbuds', 'Boat Airdopes 141', 2000, 80, 'Accessories');




insert into  orders (customer_id, status) values
(1, 'Completed'),
(2, 'Pending'),
(3, 'Completed'),
(4, 'Completed'),
(5, 'Cancelled'),
(6, 'Completed'),
(7, 'Pending'),
(8, 'Completed'),
(9, 'Shipped'),
(10, 'Completed'),
(11, 'Pending'),
(12, 'Completed'),
(13, 'Cancelled'),
(14, 'Completed'),
(15, 'Shipped');




insert into order_items (order_id, product_id, quantity, subtotal) VALUES
(1, 1, 1, 55000),
(2, 2, 1, 65000),
(3, 3, 2, 50000),
(4, 4, 1, 30000),
(5, 5, 1, 28000),
(6, 6, 1, 45000),
(7, 7, 2, 14000),
(8, 8, 3, 4500),
(9, 9, 2, 6000),
(10, 10, 1, 2500),
(11, 11, 1, 40000),
(12, 12, 1, 15000),
(13, 13, 1, 30000),
(14, 14, 1, 35000),
(15, 15, 2, 4000);




insert into  payments (order_id, amount, payment_method, status) values
(1, 55000, 'UPI', 'Paid'),
(2, 65000, 'Card', 'Pending'),
(3, 50000, 'NetBanking', 'Paid'),
(4, 30000, 'UPI', 'Paid'),
(5, 28000, 'COD', 'Failed'),
(6, 45000, 'Card', 'Paid'),
(7, 14000, 'UPI', 'Pending'),
(8, 4500, 'Card', 'Paid'),
(9, 6000, 'UPI', 'Paid'),
(10, 2500, 'UPI', 'Paid'),
(11, 40000, 'NetBanking', 'Pending'),
(12, 15000, 'UPI', 'Paid'),
(13, 30000, 'COD', 'Failed'),
(14, 35000, 'UPI', 'Paid'),
(15, 4000, 'Card', 'Paid');



-- Queries & Views for Reports

-- 1.Total sales per customer

SELECT c.name, SUM(p.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.name;

-- 2. Best-selling products
SELECT pr.name, SUM(oi.quantity) AS total_sold
FROM products pr
JOIN order_Items oi ON pr.product_id = oi.product_id
GROUP BY pr.name
ORDER BY total_sold DESC;

-- 3.Monthly sales report
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, SUM(amount) AS total_sales
FROM orders o
JOIN payments p ON o.order_id = p.order_id
GROUP BY month;


