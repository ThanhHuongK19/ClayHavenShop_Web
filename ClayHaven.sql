create database ClayHavenShop;
drop database if exists ClayHavenShop;
USE ClayHavenShop;

CREATE TABLE products (
  id INT NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  imgurl TEXT,
  description TEXT,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO products (name, quantity, price, imgurl, description) VALUES
('Roselle Ceramic', 30, 12.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item1.jpg', 'chua co mo ta'),
('Apple Flower Ceramic', 20, 17.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item2.jpg', 'chua co mo ta'),
('Purple Rose Ceramic', 30, 13.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item3.jpg', 'chua co mo ta'),
('Butterfly Pea Ceramic', 20, 14.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item4.jpg', 'chua co mo ta'),
('Rose Petal Ceramic', 15, 19.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item6.jpg', 'chua co mo ta'),
('Mix Rosemela Ceramic', 10, 14.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item7.jpg', 'chua co mo ta'),
('Honey Ceramic', 25, 13.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item5.jpg', 'chua co mo ta'),
('Spicy Ceramic', 12, 15.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item8.jpg', 'chua co mo ta'),
('Pea ceramic', 23, 13.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item9.jpg', 'chua co mo ta'),
('Ginger Ceramic', 14, 12.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item10.jpg', 'chua co mo ta'),
('Roselle Ceramic', 15, 20.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item11.jpg', 'chua co mo ta'),
('Lemon Ceramic', 10, 16.00, 'https://demo.templatesjungle.com/clayhaven/images/product-item12.jpg', 'chua co mo ta');

INSERT INTO products (name, quantity, price, imgurl, description) VALUES
('Roselle Ceramic', 30, 12.00, 'https://images.unsplash.com/photo-1523028157244-c2827982798b?w=600', 'chua co mo ta'),
('Roselle Ceramic', 30, 12.00, 'https://images.unsplash.com/photo-1666713711218-8ea7743c8ed1?w=600', 'chua co mo ta'),
('Apple Flower Ceramic', 20, 17.00, 'https://images.unsplash.com/photo-1633738510419-71f8a445fb86?w=600', 'chua co mo ta'),
('Purple Rose Ceramic', 30, 13.00, 'https://images.unsplash.com/photo-1525973779373-015bdf68e579?w=600', 'chua co mo ta'),
('Butterfly Pea Ceramic', 20, 14.00, 'https://images.unsplash.com/photo-1733459187464-29d0289750b1?w=600', 'chua co mo ta'),
('Rose Petal Ceramic', 15, 19.00, 'https://plus.unsplash.com/premium_photo-1681412204756-3ea8eda723f2?w=600', 'chua co mo ta'),
('Mix Rosemela Ceramic', 10, 14.00, 'https://images.unsplash.com/photo-1634148164019-3eddb0d33fe2?w=600', 'chua co mo ta'),
('Honey Ceramic', 25, 13.00, 'https://images.unsplash.com/photo-1683632556585-9541df069215?w=600', 'chua co mo ta'),
('Spicy Ceramic', 12, 15.00, 'https://images.unsplash.com/photo-1730818705543-db44a62fd4f7?w=600', 'chua co mo ta'),
('Pea ceramic', 23, 13.00, 'https://images.unsplash.com/photo-1526198330131-9b0bc79625e4?w=600', 'chua co mo ta'),
('Ginger Ceramic', 14, 12.00, 'https://images.unsplash.com/photo-1689202721662-3e4974a4895a?w=600', 'chua co mo ta'),
('Roselle Ceramic', 15, 20.00, 'https://images.unsplash.com/photo-1694010336210-1f0259298530?w=600', 'chua co mo ta'),
('Roselle Ceramic', 30, 12.00, 'https://images.unsplash.com/photo-1511517099458-7346484896f7?w=600', 'chua co mo ta'),
('Apple Flower Ceramic', 20, 17.00, 'https://images.unsplash.com/photo-1580485978255-49a246159b13?w=600', 'chua co mo ta'),
('Purple Rose Ceramic', 30, 13.00, 'https://plus.unsplash.com/premium_photo-1681772870179-21aca2dd510b?w=600', 'chua co mo ta'),
('Butterfly Pea Ceramic', 20, 14.00, 'https://plus.unsplash.com/premium_photo-1666974578449-d1480ed1a27a?q=80&w=687', 'chua co mo ta'),
('Rose Petal Ceramic', 15, 19.00, 'https://images.unsplash.com/photo-1600529782623-5d3cb98476c9?w=600', 'chua co mo ta'),
('Mix Rosemela Ceramic', 10, 14.00, 'https://images.unsplash.com/photo-1498480086004-2400bd8c3663?w=600', 'chua co mo ta'),
('Honey Ceramic', 25, 13.00, 'https://plus.unsplash.com/premium_photo-1680543345236-f2b4815fcd94?w=600', 'chua co mo ta'),
('Spicy Ceramic', 12, 15.00, 'https://plus.unsplash.com/premium_photo-1668704252706-69734ac9817c?q=80&w=687', 'chua co mo ta'),
('Pea ceramic', 23, 13.00, 'https://plus.unsplash.com/premium_photo-1682542226177-b22eb1ca7fcc?w=600', 'chua co mo ta'),
('Ginger Ceramic', 14, 12.00, 'https://images.unsplash.com/photo-1610635966675-f6fcaaf9b833?w=600', 'chua co mo ta'),
('Roselle Ceramic', 15, 20.00, 'https://images.unsplash.com/photo-1542234161-b0394bb94542?q=80&w=1170', 'chua co mo ta'),
('Lemon Ceramic', 10, 16.00, 'https://images.unsplash.com/photo-1592081388952-575a074f89e1?q=80&w=695', 'chua co mo ta');

drop table products;

select count(*)from products;
select * from products limit 8 offset 0;
select * from products limit 8 offset 8;
select * from products limit 8 offset 16;

select * from products
order by price desc;

select * from products 
where price > 15.00;