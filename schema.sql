-- SmartStock Lite — Milestone 3 schema (H2 compatible)

CREATE TABLE IF NOT EXISTS product (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  sku VARCHAR(64) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  category VARCHAR(128),
  reorder_level INT DEFAULT 0,
  barcode VARCHAR(128)
);

CREATE TABLE IF NOT EXISTS supplier (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255),
  phone VARCHAR(64)
);

CREATE TABLE IF NOT EXISTS stock_movement (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  product_id BIGINT NOT NULL,
  supplier_id BIGINT,
  movement_type VARCHAR(10) NOT NULL CHECK (movement_type IN ('IN','OUT','ADJUST')),
  quantity INT NOT NULL CHECK (quantity > 0),
  note VARCHAR(255),
  ts TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_movement_product FOREIGN KEY (product_id) REFERENCES product(id),
  CONSTRAINT fk_movement_supplier FOREIGN KEY (supplier_id) REFERENCES supplier(id)
);

CREATE TABLE IF NOT EXISTS orders (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  status VARCHAR(16) NOT NULL CHECK (status IN ('CREATED','PAID','SHIPPED','DELIVERED','CANCELLED')),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS order_item (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT NOT NULL,
  product_id BIGINT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  unit_price DECIMAL(12,2) NOT NULL CHECK (unit_price >= 0),
  CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(id),
  CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES product(id)
);

-- Derived stock view (for reports)
CREATE VIEW IF NOT EXISTS v_product_stock AS
SELECT p.id AS product_id,
       p.sku,
       p.name,
       COALESCE(SUM(CASE
           WHEN m.movement_type='IN' THEN m.quantity
           WHEN m.movement_type='OUT' THEN -m.quantity
           WHEN m.movement_type='ADJUST' THEN m.quantity
       END), 0) AS current_stock
FROM product p
LEFT JOIN stock_movement m ON m.product_id = p.id
GROUP BY p.id, p.sku, p.name;
