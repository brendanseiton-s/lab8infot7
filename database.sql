-- ============================================================
-- E-Commerce Database  |  ecommerce_db
-- ============================================================
CREATE DATABASE IF NOT EXISTS ecommerce_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE ecommerce_db;

CREATE TABLE IF NOT EXISTS users (
  id            INT           AUTO_INCREMENT PRIMARY KEY,
  username      VARCHAR(50)   NOT NULL UNIQUE,
  email         VARCHAR(100)  NOT NULL UNIQUE,
  password_hash VARCHAR(255)  NOT NULL,
  profile_pic   VARCHAR(255)  DEFAULT NULL, 
  role          ENUM('user','admin') DEFAULT 'user',
  created_at    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
  id            INT            AUTO_INCREMENT PRIMARY KEY,
  name          VARCHAR(255)   NOT NULL,
  description   TEXT,
  price         DECIMAL(10,2)  NOT NULL,
  stock         INT            DEFAULT 0,
  image_url     VARCHAR(500)   DEFAULT NULL,
  category      VARCHAR(100)   DEFAULT 'Uncategorized', 
  created_at    TIMESTAMP      DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
  id            INT            AUTO_INCREMENT PRIMARY KEY,
  user_id       INT            NOT NULL,
  total_amount  DECIMAL(10,2)  NOT NULL,
  status        ENUM('pending','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  created_at    TIMESTAMP      DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS order_items (
  id                INT            AUTO_INCREMENT PRIMARY KEY,
  order_id          INT            NOT NULL,
  product_id        INT            NOT NULL,
  quantity          INT            NOT NULL,
  price_at_purchase DECIMAL(10,2)  NOT NULL,
  FOREIGN KEY (order_id)   REFERENCES orders(id)   ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- Admin seed (password: Admin@123)
INSERT IGNORE INTO users (username, email, password_hash, role)
VALUES ('admin','admin@shop.com',
  '$2b$10$KIXDUuLLpNq9Y0Vh3G2EUO3VEjxWrhlP6sEZT/k5jQlEOGjNwLVUm','admin');

-- Product seeds (Updated with Categories)
INSERT IGNORE INTO products (name, description, price, stock, category) VALUES
('8K Monitor','Ultra-sharp 8K display, 240Hz refresh rate.',1200.00,15, 'Displays'),
('Mechanical Keyboard','RGB mechanical keyboard, Cherry MX switches.',150.00,40, 'Peripherals'),
('Wireless Mouse','Ergonomic 4000 DPI wireless mouse.',75.00,60, 'Peripherals'),
('Noise-Cancelling Headphones','Premium over-ear ANC headphones.',299.00,25, 'Audio'),
('USB-C Hub 7-in-1','4K HDMI, SD card, 100W PD charging.',49.00,80, 'Accessories'),
('Webcam 4K','Ultra HD webcam with ring light and ANC mic.',110.00,30, 'Video');
