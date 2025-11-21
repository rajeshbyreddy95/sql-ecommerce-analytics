-- ============================================================================
-- FASHION BOUTIQUE DATABASE SETUP
-- Copy this entire file and run in MySQL to load schema + sample data
-- ============================================================================

-- Create database
CREATE DATABASE IF NOT EXISTS fashion_boutique_analytics;
USE fashion_boutique_analytics;

-- ============================================================================
-- CREATE MAIN PRODUCTS TABLE
-- ============================================================================
CREATE TABLE IF NOT EXISTS fashion_products (
    product_id VARCHAR(20) PRIMARY KEY,
    category VARCHAR(50) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    season VARCHAR(20),
    size VARCHAR(5),
    color VARCHAR(30),
    original_price DECIMAL(10, 2) NOT NULL,
    markdown_percentage DECIMAL(5, 2) DEFAULT 0,
    current_price DECIMAL(10, 2) NOT NULL,
    purchase_date DATE,
    stock_quantity INT DEFAULT 0,
    customer_rating DECIMAL(3, 1),
    is_returned BOOLEAN DEFAULT FALSE,
    return_reason VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for performance
CREATE INDEX idx_category ON fashion_products(category);
CREATE INDEX idx_brand ON fashion_products(brand);
CREATE INDEX idx_season ON fashion_products(season);
CREATE INDEX idx_purchase_date ON fashion_products(purchase_date);
CREATE INDEX idx_is_returned ON fashion_products(is_returned);
CREATE INDEX idx_rating ON fashion_products(customer_rating);

-- ============================================================================
-- INSERT SAMPLE DATA (First 50 rows from dataset)
-- ============================================================================
INSERT INTO fashion_products VALUES
('FB000001', 'Outerwear', 'Zara', 'Spring', 'XL', 'Red', 196.01, 0.0, 196.01, '2025-07-05', 37, 3.0, FALSE, NULL, NOW()),
('FB000002', 'Tops', 'Uniqlo', 'Winter', 'L', 'Pink', 119.64, 0.0, 119.64, '2025-08-06', 2, 2.5, FALSE, NULL, NOW()),
('FB000003', 'Accessories', 'Uniqlo', 'Winter', '', 'Black', 33.8, 0.0, 33.8, '2025-08-06', 22, 4.3, FALSE, NULL, NOW()),
('FB000004', 'Shoes', 'Uniqlo', 'Spring', 'XL', 'Black', 75.36, 0.0, 75.36, '2025-07-07', 48, 2.6, FALSE, NULL, NOW()),
('FB000005', 'Tops', 'Banana Republic', 'Winter', 'XL', 'Black', 105.02, 0.0, 105.02, '2025-08-06', 10, NULL, FALSE, NULL, NOW()),
('FB000006', 'Accessories', 'Zara', 'Fall', '', 'White', 35.03, 35.4, 22.63, '2025-08-06', 38, 2.9, TRUE, 'Color Mismatch', NOW()),
('FB000007', 'Bottoms', 'Zara', 'Spring', 'S', 'Gray', 53.83, 54.5, 24.49, '2024-10-29', 38, 2.6, FALSE, NULL, NOW()),
('FB000008', 'Dresses', 'Mango', 'Winter', 'XL', 'Blue', 91.55, 22.1, 71.32, '2025-08-06', 47, 1.6, FALSE, NULL, NOW()),
('FB000009', 'Outerwear', 'Uniqlo', 'Spring', 'XL', 'Green', 227.73, 12.8, 198.58, '2025-03-24', 14, NULL, FALSE, NULL, NOW()),
('FB000010', 'Outerwear', 'H&M', 'Fall', 'XXL', 'Pink', 248.41, 10.9, 221.33, '2025-08-06', 37, NULL, FALSE, NULL, NOW()),
('FB000011', 'Tops', 'Mango', 'Spring', 'L', 'Black', 116.84, 0.0, 116.84, '2025-04-25', 3, 4.4, FALSE, NULL, NOW()),
('FB000012', 'Shoes', 'Uniqlo', 'Winter', 'S', 'Blue', 146.98, 0.0, 146.98, '2025-08-06', 2, 3.4, FALSE, NULL, NOW()),
('FB000013', 'Bottoms', 'Ann Taylor', 'Spring', 'S', 'White', 37.51, 0.0, 37.51, '2025-01-04', 43, NULL, FALSE, NULL, NOW()),
('FB000014', 'Dresses', 'Uniqlo', 'Fall', 'XS', 'Beige', 48.15, 0.0, 48.15, '2025-08-06', 39, 1.6, FALSE, NULL, NOW()),
('FB000015', 'Tops', 'Mango', 'Winter', 'M', 'Beige', 79.66, 0.0, 79.66, '2025-08-06', 7, 1.7, FALSE, NULL, NOW()),
('FB000016', 'Accessories', 'Mango', 'Winter', '', 'Green', 67.57, 0.0, 67.57, '2025-08-06', 17, 2.4, FALSE, NULL, NOW()),
('FB000017', 'Shoes', 'Gap', 'Summer', 'S', 'Beige', 123.53, 0.0, 123.53, '2025-08-06', 14, 4.6, FALSE, NULL, NOW()),
('FB000018', 'Tops', 'Ann Taylor', 'Winter', 'L', 'Navy', 102.35, 0.0, 102.35, '2025-08-06', 14, 3.5, FALSE, NULL, NOW()),
('FB000019', 'Outerwear', 'Mango', 'Summer', 'M', 'Purple', 137.95, 58.5, 57.25, '2025-08-06', 16, 4.1, FALSE, NULL, NOW()),
('FB000020', 'Outerwear', 'Banana Republic', 'Summer', 'XXL', 'Gray', 142.59, 0.0, 142.59, '2025-08-06', 1, 3.7, FALSE, NULL, NOW()),
('FB000021', 'Bottoms', 'Mango', 'Fall', 'L', 'Beige', 33.33, 21.8, 26.06, '2025-08-06', 42, NULL, FALSE, NULL, NOW()),
('FB000022', 'Accessories', 'Zara', 'Spring', '', 'Brown', 62.3, 0.0, 62.3, '2024-09-24', 10, 2.5, FALSE, NULL, NOW()),
('FB000023', 'Accessories', 'Zara', 'Winter', '', 'Pink', 38.48, 0.0, 38.48, '2025-08-06', 46, 1.2, FALSE, NULL, NOW()),
('FB000024', 'Dresses', 'Banana Republic', 'Summer', 'XL', 'Green', 91.36, 0.0, 91.36, '2025-08-06', 37, 1.2, TRUE, 'Size Issue', NOW()),
('FB000025', 'Tops', 'Forever21', 'Fall', 'XS', 'Blue', 80.47, 29.1, 57.05, '2025-08-06', 38, 3.6, FALSE, NULL, NOW()),
('FB000026', 'Bottoms', 'Uniqlo', 'Spring', 'M', 'Red', 40.89, 34.0, 26.99, '2025-06-11', 16, 3.7, FALSE, NULL, NOW()),
('FB000027', 'Bottoms', 'Banana Republic', 'Summer', 'L', 'Red', 47.04, 36.0, 30.11, '2025-08-06', 25, 1.1, TRUE, 'Damaged', NOW()),
('FB000028', 'Bottoms', 'Gap', 'Summer', 'M', 'Blue', 53.37, 0.0, 53.37, '2025-08-06', 28, 3.8, FALSE, NULL, NOW()),
('FB000029', 'Dresses', 'Ann Taylor', 'Summer', 'L', 'White', 114.35, 0.0, 114.35, '2025-08-06', 6, 1.2, FALSE, NULL, NOW()),
('FB000030', 'Shoes', 'Gap', 'Spring', 'XL', 'Red', 77.63, 0.0, 77.63, '2024-10-24', 1, NULL, FALSE, NULL, NOW()),
('FB000031', 'Shoes', 'Uniqlo', 'Summer', 'S', 'Red', 71.29, 0.0, 71.29, '2025-08-06', 37, 4.1, TRUE, 'Quality Issue', NOW()),
('FB000032', 'Tops', 'Gap', 'Spring', 'L', 'Purple', 37.43, 24.4, 28.3, '2025-04-16', 5, NULL, FALSE, NULL, NOW()),
('FB000033', 'Shoes', 'Zara', 'Spring', 'XL', 'Purple', 143.78, 0.0, 143.78, '2024-10-16', 43, 1.1, FALSE, NULL, NOW()),
('FB000034', 'Tops', 'Banana Republic', 'Summer', 'XL', 'Gray', 88.23, 0.0, 88.23, '2025-08-06', 44, 1.6, FALSE, NULL, NOW()),
('FB000035', 'Accessories', 'Forever21', 'Fall', '', 'Navy', 58.57, 0.0, 58.57, '2025-08-06', 38, 1.5, FALSE, NULL, NOW()),
('FB000036', 'Tops', 'Uniqlo', 'Winter', 'XXL', 'White', 119.7, 5.7, 112.88, '2025-08-06', 37, 4.9, FALSE, NULL, NOW()),
('FB000037', 'Bottoms', 'Banana Republic', 'Fall', 'XXL', 'Green', 97.06, 47.8, 50.67, '2025-08-06', 31, 4.1, FALSE, NULL, NOW()),
('FB000038', 'Dresses', 'Banana Republic', 'Summer', 'L', 'White', 110.09, 0.0, 110.09, '2025-08-06', 32, 3.4, FALSE, NULL, NOW()),
('FB000039', 'Shoes', 'Zara', 'Winter', 'XS', 'Green', 198.42, 14.2, 170.24, '2025-08-06', 10, NULL, FALSE, NULL, NOW()),
('FB000040', 'Bottoms', 'Banana Republic', 'Winter', '', 'Purple', 101.72, 0.0, 101.72, '2025-08-06', 40, NULL, FALSE, NULL, NOW()),
('FB000041', 'Tops', 'Uniqlo', 'Summer', 'S', 'White', 117.86, 0.0, 117.86, '2025-08-06', 6, NULL, FALSE, NULL, NOW()),
('FB000042', 'Tops', 'Ann Taylor', 'Summer', 'M', 'Green', 78.86, 0.0, 78.86, '2025-08-06', 22, 4.3, FALSE, NULL, NOW()),
('FB000043', 'Outerwear', 'Zara', 'Winter', 'XS', 'Navy', 216.16, 51.4, 105.05, '2025-08-06', 36, 4.0, FALSE, NULL, NOW()),
('FB000044', 'Shoes', 'Zara', 'Spring', 'XL', 'Pink', 129.85, 0.0, 129.85, '2025-04-25', 36, 3.3, FALSE, NULL, NOW()),
('FB000045', 'Tops', 'Banana Republic', 'Winter', 'XXL', 'Green', 111.3, 0.0, 111.3, '2025-08-06', 11, 1.7, FALSE, NULL, NOW()),
('FB000046', 'Dresses', 'Uniqlo', 'Summer', 'XL', 'Brown', 73.65, 0.0, 73.65, '2025-08-06', 33, 3.6, FALSE, NULL, NOW()),
('FB000047', 'Shoes', 'Mango', 'Summer', 'L', 'Pink', 147.13, 30.3, 102.55, '2025-08-06', 13, 4.4, FALSE, NULL, NOW()),
('FB000048', 'Accessories', 'Ann Taylor', 'Winter', '', 'Green', 44.6, 53.9, 20.56, '2025-08-06', 42, 2.4, FALSE, NULL, NOW()),
('FB000049', 'Bottoms', 'Forever21', 'Summer', 'XL', 'White', 101.8, 0.0, 101.8, '2025-08-06', 7, 2.8, FALSE, NULL, NOW());

-- ============================================================================
-- VERIFY DATA LOAD
-- ============================================================================
SELECT 'Data Load Complete!' as status;
SELECT COUNT(*) as total_products FROM fashion_products;
SELECT COUNT(DISTINCT category) as total_categories FROM fashion_products;
SELECT COUNT(DISTINCT brand) as total_brands FROM fashion_products;
SELECT COUNT(*) as returned_items FROM fashion_products WHERE is_returned = TRUE;

-- ============================================================================
-- SAMPLE QUERIES TO TEST
-- ============================================================================

-- Test Query 1: Category overview
SELECT category, COUNT(*) as products, ROUND(AVG(customer_rating), 2) as avg_rating
FROM fashion_products
GROUP BY category
ORDER BY products DESC;

-- Test Query 2: Top brands by satisfaction
SELECT brand, COUNT(*) as products, ROUND(AVG(customer_rating), 2) as avg_rating
FROM fashion_products
WHERE customer_rating IS NOT NULL
GROUP BY brand
ORDER BY avg_rating DESC
LIMIT 5;

-- Test Query 3: Markdown effectiveness
SELECT 
    CASE WHEN markdown_percentage = 0 THEN 'Full Price'
         WHEN markdown_percentage <= 20 THEN 'Light Markdown'
         ELSE 'Heavy Markdown' END as markdown_tier,
    COUNT(*) as products,
    ROUND(AVG(customer_rating), 2) as avg_rating
FROM fashion_products
GROUP BY markdown_tier;

-- ============================================================================
-- Database is ready! Now run the case study queries from 03_case_study_queries.sql
-- ============================================================================
