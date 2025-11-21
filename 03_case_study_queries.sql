-- ============================================================================
-- FASHION BOUTIQUE ANALYTICS - SQL CASE STUDY PROJECT
-- Data Analyst Portfolio Project
-- ============================================================================
-- This file contains real-world SQL queries demonstrating advanced analytics
-- skills including aggregation, window functions, CTEs, and subqueries.
-- ============================================================================


-- ============================================================================
-- CASE 1: PRODUCT PERFORMANCE ANALYSIS
-- ============================================================================
-- Problem: Identify top and bottom performing products by various metrics
-- Business Use: Understand which products are driving revenue and which need attention

-- Query 1.1: Top 10 products by current value in inventory
-- This shows which products represent the most value for the business
SELECT 
    product_id,
    category,
    brand,
    color,
    current_price,
    stock_quantity,
    ROUND(current_price * stock_quantity, 2) as inventory_value,
    customer_rating,
    CASE 
        WHEN customer_rating >= 4.0 THEN 'High Quality'
        WHEN customer_rating >= 3.0 THEN 'Good Quality'
        WHEN customer_rating >= 2.0 THEN 'Average Quality'
        ELSE 'Poor Quality'
    END as quality_segment
FROM fashion_products
WHERE stock_quantity > 0
ORDER BY inventory_value DESC
LIMIT 10;


-- Query 1.2: Products with high markdown percentage - discount effectiveness analysis
-- Shows which products needed heavy discounting and their performance
SELECT 
    product_id,
    brand,
    category,
    original_price,
    markdown_percentage,
    current_price,
    stock_quantity,
    customer_rating,
    is_returned,
    ROUND(original_price * (markdown_percentage / 100), 2) as discount_amount,
    ROUND((1 - (current_price / original_price)) * 100, 2) as actual_discount_pct
FROM fashion_products
WHERE markdown_percentage > 30
ORDER BY markdown_percentage DESC;


-- ============================================================================
-- CASE 2: CATEGORY & BRAND PERFORMANCE ANALYSIS
-- ============================================================================
-- Problem: Compare performance across categories and brands
-- Business Use: Optimize inventory allocation and vendor negotiations

-- Query 2.1: Category-wise revenue and return analysis
-- Aggregated view showing total inventory value and health metrics by category
SELECT 
    category,
    COUNT(*) as total_products,
    COUNT(DISTINCT brand) as unique_brands,
    ROUND(AVG(current_price), 2) as avg_product_price,
    ROUND(SUM(current_price * stock_quantity), 2) as total_inventory_value,
    SUM(stock_quantity) as total_stock,
    ROUND(AVG(customer_rating), 2) as avg_rating,
    SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) as returned_count,
    ROUND(
        (SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2
    ) as return_rate_pct
FROM fashion_products
GROUP BY category
ORDER BY total_inventory_value DESC;


-- Query 2.2: Brand performance scorecard
-- Multi-dimensional brand analysis for vendor evaluation
SELECT 
    brand,
    COUNT(*) as products_in_catalog,
    ROUND(AVG(current_price), 2) as avg_price_point,
    ROUND(AVG(customer_rating), 2) as avg_customer_rating,
    SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) as total_returns,
    ROUND(
        (SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2
    ) as return_rate_pct,
    SUM(CASE WHEN customer_rating >= 4.0 THEN 1 ELSE 0 END) as high_rated_products,
    ROUND(SUM(current_price * stock_quantity), 2) as total_value_in_stock
FROM fashion_products
GROUP BY brand
HAVING COUNT(*) >= 2
ORDER BY avg_customer_rating DESC, return_rate_pct ASC;


-- ============================================================================
-- CASE 3: MARKDOWN STRATEGY EFFECTIVENESS
-- ============================================================================
-- Problem: Evaluate if markdowns are helping move inventory or damaging quality perception
-- Business Use: Optimize pricing strategy and margins

-- Query 3.1: Markdown impact on customer satisfaction
-- Compare ratings between full price and markdown items
SELECT 
    CASE 
        WHEN markdown_percentage = 0 THEN 'Full Price (No Markdown)'
        WHEN markdown_percentage > 0 AND markdown_percentage <= 20 THEN 'Light Markdown (1-20%)'
        WHEN markdown_percentage > 20 AND markdown_percentage <= 40 THEN 'Moderate Markdown (21-40%)'
        ELSE 'Heavy Markdown (>40%)'
    END as price_strategy,
    COUNT(*) as product_count,
    ROUND(AVG(customer_rating), 2) as avg_rating,
    ROUND(AVG(original_price), 2) as avg_original_price,
    ROUND(AVG(current_price), 2) as avg_selling_price,
    SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) as return_count,
    ROUND(
        (SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2
    ) as return_rate_pct
FROM fashion_products
GROUP BY price_strategy
ORDER BY FIELD(price_strategy, 'Full Price (No Markdown)', 'Light Markdown (1-20%)', 
    'Moderate Markdown (21-40%)', 'Heavy Markdown (>40%)');


-- Query 3.2: Revenue loss analysis due to markdowns
-- Calculate actual revenue impact of discount strategy
SELECT 
    product_id,
    category,
    brand,
    original_price,
    current_price,
    markdown_percentage,
    stock_quantity,
    ROUND(original_price * stock_quantity, 2) as potential_revenue_at_original_price,
    ROUND(current_price * stock_quantity, 2) as actual_revenue_at_current_price,
    ROUND((original_price - current_price) * stock_quantity, 2) as revenue_lost_due_to_markdown,
    customer_rating,
    is_returned
FROM fashion_products
WHERE markdown_percentage > 0
ORDER BY revenue_lost_due_to_markdown DESC
LIMIT 15;


-- ============================================================================
-- CASE 4: INVENTORY HEALTH & STOCK MANAGEMENT
-- ============================================================================
-- Problem: Identify inventory risk items and opportunities
-- Business Use: Warehouse management and procurement decisions

-- Query 4.1: Inventory health status with segmentation
-- Using window functions to rank and segment products
WITH product_ranked AS (
    SELECT 
        product_id,
        category,
        brand,
        stock_quantity,
        current_price,
        customer_rating,
        is_returned,
        markdown_percentage,
        ROUND(current_price * stock_quantity, 2) as inventory_value,
        ROW_NUMBER() OVER (PARTITION BY category ORDER BY current_price DESC) as price_rank_in_category,
        RANK() OVER (ORDER BY stock_quantity DESC) as stock_rank_overall
    FROM fashion_products
)
SELECT 
    product_id,
    category,
    brand,
    stock_quantity,
    current_price,
    inventory_value,
    CASE 
        WHEN stock_quantity = 0 THEN 'Out of Stock - Needs Reorder'
        WHEN stock_quantity BETWEEN 1 AND 5 THEN 'Low Stock - Action Required'
        WHEN stock_quantity BETWEEN 6 AND 20 THEN 'Moderate Stock'
        WHEN stock_quantity > 20 THEN 'Healthy Stock'
    END as stock_status,
    CASE 
        WHEN customer_rating >= 4.0 THEN 'High Demand Expected'
        WHEN customer_rating >= 3.0 THEN 'Normal Demand'
        ELSE 'Low Demand - Potential Overstock'
    END as demand_forecast,
    stock_rank_overall,
    price_rank_in_category
FROM product_ranked
ORDER BY inventory_value DESC;


-- Query 4.2: Dead stock and slow-moving items
-- Identify products that need urgent action
SELECT 
    product_id,
    category,
    brand,
    color,
    stock_quantity,
    current_price,
    markdown_percentage,
    customer_rating,
    is_returned,
    return_reason,
    CASE 
        WHEN stock_quantity > 30 AND customer_rating < 2.5 THEN 'Critical - Heavy Stock + Low Rating'
        WHEN stock_quantity > 30 AND markdown_percentage > 40 THEN 'Warning - Overstocked + Discounted'
        WHEN is_returned = TRUE AND stock_quantity > 20 THEN 'Risk - High Returns + Excess Stock'
        WHEN customer_rating IS NULL AND stock_quantity > 15 THEN 'Concern - No Feedback + Good Stock'
        ELSE 'Monitor'
    END as action_required
FROM fashion_products
WHERE (stock_quantity > 25 AND customer_rating < 3.0) 
   OR (stock_quantity > 30 AND markdown_percentage > 35)
   OR (is_returned = TRUE AND stock_quantity > 15)
ORDER BY stock_quantity DESC;


-- ============================================================================
-- CASE 5: QUALITY & RETURN ANALYSIS
-- ============================================================================
-- Problem: Understand return patterns and quality issues
-- Business Use: Supplier management and quality improvement

-- Query 5.1: Return analysis by category and reason
-- Deep dive into why products are being returned
SELECT 
    category,
    CASE 
        WHEN return_reason IS NULL THEN 'No Returns'
        ELSE return_reason
    END as return_reason,
    COUNT(*) as return_count,
    ROUND(
        (COUNT(*) / (SELECT COUNT(*) FROM fashion_products WHERE category = fp.category)) * 100, 
        2
    ) as return_rate_pct,
    ROUND(AVG(customer_rating), 2) as avg_rating_of_returned_items,
    COUNT(DISTINCT brand) as brands_affected
FROM fashion_products fp
WHERE is_returned = TRUE
GROUP BY category, return_reason
ORDER BY category, return_count DESC;


-- Query 5.2: High-risk brands - quality concerns
-- Identify vendors with potential quality issues
SELECT 
    brand,
    COUNT(*) as total_products,
    SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) as returned_products,
    ROUND(
        (SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2
    ) as return_rate_pct,
    GROUP_CONCAT(DISTINCT return_reason) as return_reasons,
    ROUND(AVG(CASE WHEN is_returned = FALSE THEN customer_rating END), 2) as avg_rating_for_non_returned,
    ROUND(AVG(CASE WHEN is_returned = TRUE THEN customer_rating END), 2) as avg_rating_for_returned
FROM fashion_products
GROUP BY brand
HAVING SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) > 0
ORDER BY return_rate_pct DESC;


-- ============================================================================
-- CASE 6: SEASONAL & COLOR TREND ANALYSIS
-- ============================================================================
-- Problem: Identify seasonal trends and color preferences
-- Business Use: Inventory planning and design decisions

-- Query 6.1: Seasonal product performance
-- Understanding which seasons sell best
SELECT 
    season,
    COUNT(*) as products_in_season,
    ROUND(AVG(customer_rating), 2) as avg_satisfaction,
    ROUND(AVG(current_price), 2) as avg_price_point,
    SUM(stock_quantity) as total_stock_available,
    ROUND(SUM(current_price * stock_quantity), 2) as total_inventory_value,
    ROUND(AVG(markdown_percentage), 2) as avg_discount_applied,
    SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) as return_count,
    COUNT(DISTINCT brand) as unique_brands
FROM fashion_products
WHERE season IS NOT NULL
GROUP BY season
ORDER BY total_inventory_value DESC;


-- Query 6.2: Color preference analysis by category
-- Which colors are preferred in each category
SELECT 
    category,
    color,
    COUNT(*) as product_count,
    ROUND(AVG(customer_rating), 2) as avg_rating,
    ROUND(AVG(current_price), 2) as avg_price,
    SUM(stock_quantity) as total_stock,
    SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) as return_count,
    ROUND(SUM(current_price * stock_quantity), 2) as total_value
FROM fashion_products
WHERE color IS NOT NULL AND color != ''
GROUP BY category, color
HAVING COUNT(*) >= 2
ORDER BY category, avg_rating DESC, product_count DESC;


-- ============================================================================
-- CASE 7: SIZE ANALYSIS & AVAILABILITY
-- ============================================================================
-- Problem: Are certain sizes over/under stocked?
-- Business Use: Size-based procurement planning

-- Query 7.1: Size distribution and stock levels
-- Understanding size availability across inventory
SELECT 
    category,
    size,
    COUNT(*) as product_count,
    SUM(stock_quantity) as total_stock,
    ROUND(AVG(stock_quantity), 2) as avg_stock_per_size,
    ROUND(AVG(customer_rating), 2) as avg_rating,
    ROUND(AVG(current_price), 2) as avg_price,
    ROUND(SUM(current_price * stock_quantity), 2) as total_inventory_value
FROM fashion_products
WHERE size IS NOT NULL AND size != ''
GROUP BY category, size
ORDER BY category, total_inventory_value DESC;


-- ============================================================================
-- CASE 8: PRICING INTELLIGENCE
-- ============================================================================
-- Problem: Optimize pricing strategy based on quality and demand signals
-- Business Use: Dynamic pricing and margin optimization

-- Query 8.1: Price vs Quality relationship
-- Understanding if higher prices correspond to better ratings
SELECT 
    CASE 
        WHEN current_price < 50 THEN 'Budget (<$50)'
        WHEN current_price >= 50 AND current_price < 100 THEN 'Mid-Range ($50-$100)'
        WHEN current_price >= 100 AND current_price < 150 THEN 'Premium ($100-$150)'
        ELSE 'Luxury (>$150)'
    END as price_segment,
    COUNT(*) as product_count,
    ROUND(AVG(current_price), 2) as avg_price,
    ROUND(AVG(customer_rating), 2) as avg_rating,
    SUM(stock_quantity) as total_stock,
    ROUND(
        (SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2
    ) as return_rate_pct,
    ROUND(AVG(markdown_percentage), 2) as avg_markdown_applied
FROM fashion_products
GROUP BY price_segment
ORDER BY FIELD(price_segment, 'Budget (<$50)', 'Mid-Range ($50-$100)', 'Premium ($100-$150)', 'Luxury (>$150)');


-- Query 8.2: Margin analysis - actual vs potential
-- Understanding profitability of current pricing strategy
SELECT 
    category,
    brand,
    COUNT(*) as product_count,
    ROUND(AVG(original_price), 2) as avg_original_price,
    ROUND(AVG(current_price), 2) as avg_current_price,
    ROUND(AVG(markdown_percentage), 2) as avg_markdown_pct,
    ROUND(
        ((AVG(original_price) - AVG(current_price)) / AVG(original_price)) * 100, 
        2
    ) as avg_actual_discount_pct,
    ROUND(AVG(customer_rating), 2) as avg_rating,
    SUM(stock_quantity) as available_quantity
FROM fashion_products
GROUP BY category, brand
ORDER BY avg_actual_discount_pct DESC
LIMIT 15;


-- ============================================================================
-- CASE 9: CUSTOMER SATISFACTION INSIGHTS
-- ============================================================================
-- Problem: Identify satisfaction drivers and pain points
-- Business Use: Focus quality improvement efforts

-- Query 9.1: Rating distribution and insights
-- Understand overall satisfaction levels
SELECT 
    CASE 
        WHEN customer_rating >= 4.5 THEN 'Excellent (4.5+)'
        WHEN customer_rating >= 4.0 THEN 'Very Good (4.0-4.5)'
        WHEN customer_rating >= 3.5 THEN 'Good (3.5-4.0)'
        WHEN customer_rating >= 3.0 THEN 'Acceptable (3.0-3.5)'
        WHEN customer_rating >= 2.0 THEN 'Poor (2.0-3.0)'
        WHEN customer_rating IS NOT NULL THEN 'Very Poor (<2.0)'
        ELSE 'No Rating'
    END as satisfaction_level,
    COUNT(*) as product_count,
    ROUND(AVG(CAST(customer_rating AS DECIMAL)), 2) as avg_rating,
    SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) as returns_in_segment,
    ROUND(
        (SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2
    ) as return_rate_pct,
    ROUND(AVG(markdown_percentage), 2) as avg_markdown_in_segment
FROM fashion_products
GROUP BY satisfaction_level
ORDER BY FIELD(satisfaction_level, 'Excellent (4.5+)', 'Very Good (4.0-4.5)', 'Good (3.5-4.0)', 
    'Acceptable (3.0-3.5)', 'Poor (2.0-3.0)', 'Very Poor (<2.0)', 'No Rating');


-- ============================================================================
-- CASE 10: ACTIONABLE INSIGHTS & RECOMMENDATIONS
-- ============================================================================
-- Problem: Generate strategic recommendations
-- Business Use: Executive dashboard and action items

-- Query 10.1: Top 5 opportunities - Quick wins
-- Products that need minor adjustments
SELECT 
    product_id,
    category,
    brand,
    'High Rating + Overstocked' as opportunity_type,
    customer_rating,
    stock_quantity,
    ROUND(current_price * stock_quantity, 2) as blocked_capital,
    'Consider limited time promotion to clear stock while satisfaction is high' as recommendation
FROM fashion_products
WHERE customer_rating >= 4.0 
  AND stock_quantity > 25
  AND markdown_percentage < 20
LIMIT 5;


-- Query 10.2: Critical issues - Urgent action needed
-- Products creating business risk
SELECT 
    product_id,
    category,
    brand,
    CASE 
        WHEN is_returned = TRUE AND customer_rating < 2.5 THEN 'Quality + High Return'
        WHEN stock_quantity > 40 AND customer_rating < 2.0 THEN 'Deadstock + Poor Rating'
        WHEN markdown_percentage > 50 AND stock_quantity > 20 THEN 'Heavily Discounted + Overstocked'
    END as risk_type,
    stock_quantity,
    customer_rating,
    markdown_percentage,
    is_returned,
    return_reason,
    'Escalate to product manager for clearance decision' as action_required
FROM fashion_products
WHERE (is_returned = TRUE AND customer_rating < 2.5)
   OR (stock_quantity > 40 AND customer_rating < 2.0)
   OR (markdown_percentage > 50 AND stock_quantity > 20);


-- ============================================================================
-- SUMMARY STATISTICS FOR EXECUTIVE REPORT
-- ============================================================================

-- Overall portfolio health snapshot
SELECT 
    'PORTFOLIO HEALTH SNAPSHOT' as metric_category,
    COUNT(*) as total_products,
    ROUND(SUM(current_price * stock_quantity), 2) as total_inventory_value,
    ROUND(AVG(customer_rating), 2) as avg_customer_satisfaction,
    ROUND(
        (SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) / COUNT(*)) * 100, 
        2
    ) as overall_return_rate_pct,
    COUNT(DISTINCT category) as product_categories,
    COUNT(DISTINCT brand) as unique_brands
FROM fashion_products;
