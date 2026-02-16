CREATE database ecommerce;
USE ecommerce;

-- CREATE table customers
CREATE table customers 
(
  id INT primary key auto_increment,
  name varchar(50),
  email varchar(50),
  address varchar(200)
);

-- Details present in customers table
INSERT into customers(name,email,address) values
("Priya", "priyadh132@gmail.com","KK nagar, Chennai"),
("shreyas","shreyasd1524@gmail.com","JP nagar, Bangalore"),
("Anjali","anjali@gmail.com", "Krishnarajapuram, Bangalore"),
("Kiran", "kiran@gmail.com", "Vidyraranyapuram, Bangalore"),
("Sneha", "asneha@gmail.com", "Marathalli, Bangalore"),
("Arjun", "arjun@gmail.com", "Electronic city, Bangalore"),
("Divya Suresh", "divya@gmail.com", "Yelahanka, Bangalore"),
("Rahul", "rahul@gmail.com", "Kempegowda, Bangalore"),
("Meera", "meera@gmail.com", "Majestic, Bangalore"),
("Vikram", "vikram@gmail.com", "Whitefield, Bangalore");

-- CREATE table orders
CREATE table orders 
(
  id INT primary key auto_increment,
  customer_id INT,
  foreign key (customer_id) references customers(id),
  order_date DATE,
  total_amount DECIMAL(10,3)   
);

-- insert details of orders table
INSERT INTO orders(customer_id,order_date,total_amount) VALUES
(1,"2026-01-25",460.00),
(2,"2026-02-05",2200.00),
(3,"2026-01-01",549.00),
(4,"2026-02-12",2300.00),
(5,"2026-01-15",26999.00),
(6,"2026-01-14",1720.00),
(7,"2026-02-06",12500.00),
(8,"2026-01-05",2300.00),
(9,"2026-02-14",1220.00),
(10,"2026-01-24",120.00),
(9, "2026-02-20", 1220.00),
(9, "2026-02-25", 220.00);


-- CREATE table products
CREATE table products 
(
  id INT primary key auto_increment,
  name varchar(100),
  price DECIMAL(10,3),
  description varchar(300)
);

-- Insert 10 products in the table "products"
INSERT INTO products (name, price, description) VALUES
("Product A", 220.00, "Tide Plus Detergent Washing Powder - 3liter Mega Saver Pack | Jasmine & Rose Fragrance | Removes deep-seated Oil, Gravy, Tea Stains | World No. 1 Detergent Brand"),
("Product B", 120.00, "3-in-1 Laundry PODs Detergent, Pack of 10 PODs | Specially designed for use in Washing Machines only | Removes Stains | Freshens clothes | Softens Fabric | Brightens Colours | Upto 8 KG"),
("Product C", 183.00,"Swiss Beauty Pure Matte Creamy Lipstick | Non-drying, Highly pigmented Lipstick | Shade- Brandy Harrington, 3.8gm|"),
("Product D", 2200.00, "Lenovo L24-4C | 24inch (60.96cm) FHD IPS 144Hz Ultraslim Monitor | 1ms, 2x3W Speakers, AMD FreeSync, 99% sRGB, 1x HDMI 1.4, 1x VGA| Tilt | Grey | 67DDKAC6IN"),
("Product E", 1150.00, "Boldfit Sneakers for Man Lightweight Shoes for Men Comfortable Sneakers for Men Air Mesh Casual Shoes Mens Soft Cushion Insole Lace Up Casual Boys Shoe Sneaker DripBloc"),
("Product F", 860.00, "Brand: KLOSIA | Women Rayon Printed Anarkali Kurta and Pant with Dupatta Set"),
("Product G", 2300.00, "Logitech Brio 100 Full HD 1080P Webcam for Meetings and Streaming, Auto-Light Balance, Built-in Mic, Privacy Shutter, USB-A, for Microsoft Teams, Google Meet, Zoom and More- Graphite"),
("Product H", 26999.00, "Samsung Galaxy A55 5G (Awesome Navy, 8GB RAM, 256GB Storage) | AI Mobile | 50MP Main Camera (OIS) | Super HDR Video| Nightography | IP67 | Gorilla Glass Victus+ | sAMOLED | Gaming Smartphone"),
("Product I", 12500.00, "Redmi Pad 2 Pro [Smartchoice] | 12000mAh | Snapdragon 7s Gen 4 |12.1-inch, 2.5K Display |83+ Days Standby |HyperOS 2 |120Hz| Dolby Vision Atmos | Wi-Fi 6| AI Powered | 8GB,128GB |Graphite Grey");

-- Retrieve all customers who have placed an order in the last 30 days
select c.id,c.name,o.order_date  from customers c inner join orders o on c.id=o.customer_id where o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- Get the total amount of all orders placed by each customer
select c.name as Customer_Name , SUM(o.total_amount) as Total_Amount from customers c inner join orders o on c.id = o.customer_id group by c.id, c.name;

-- Update the price of Product C to 45.00
UPDATE products set price=45.00 where name="Product C";
select * from products

-- Add a new column discount to the products table
ALTER table products ADD discount DECIMAL(10,2) DEFAULT 0.0;
select * from products

-- Retrieve the top 3 products with the highest price
select name,price from products order by price desc limit 3;

-- Join the orders and customers tables to retrieve the customer's name and order date for each order
select c.name, o.order_date from customers c join orders o on o.customer_id = c.id; 

-- Retrieve the orders with a total amount greater than 150.00
select * from orders where total_amount > 150.00;

-- Normalize the database by creating a separate table for order items and updating the orders table to reference the order_items table
CREATE table order_items
( id int PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  product_id INT,
  quantity INT,
  price_at_purchase DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO order_items(order_id,product_id,quantity,price_at_purchase) VALUES
(1, 1, 1, 220.00),
(1, 2, 2, 120.00),
(2, 4, 1, 2200.00),
(3, 3, 3, 183.00),
(4, 5, 2, 1150.00),
(5, 8, 1, 26999.00),
(6, 6, 2, 860.00),
(7, 9, 1, 12500.00),
(8, 7, 1, 2300.00),
(9, 1, 5, 220.00),
(9, 2, 1, 120.00),
(10, 2, 1, 120.00),
(9, 1, 1, 220.00);

-- Retrieve the average total of all orders
select avg(total_amount) as average_total_amount from orders;

-- Get the names of customers who have ordered Product A
select distinct c.name from orders o join customers c on o.customer_id = c.id
join order_items oi on o.id = oi.order_id
join products p on p.id = oi.product_id 
where p.name = "Product A" ;



