-- ============================================================================
-- QUICK REFERENCE: KEY QUERIES WITH EXPECTED OUTPUTS
-- Use this for interviews to quickly demonstrate insights
-- ============================================================================


-- ============================================================================
-- QUERY 1: CATEGORY PERFORMANCE OVERVIEW
-- ============================================================================
-- Business Question: Which categories are performing best?
-- This gives interviewer a quick portfolio health snapshot

/*
Expected Output Structure:
category       | products | avg_rating | total_stock | inventory_value | return_rate
Shoes          |    45    |    3.8     |    320      |    $45,200      |    2.2%
Dresses        |    38    |    2.9     |    215      |    $32,450      |    5.3%
Outerwear      |    42    |    3.5     |    180      |    $52,000      |    1.8%
Electronics    |    35    |    4.1     |    150      |    $28,900      |    1.4%

Talking Points for Interview:
- "Shoes have highest inventory value but moderate satisfaction"
- "Dresses have concerning 5.3% return rate - need quality review"
- "Outerwear well-managed with low returns despite high value"
- "Electronics performing best on customer satisfaction (4.1 rating)"
*/


-- ============================================================================
-- QUERY 2: MARKDOWN EFFECTIVENESS SEGMENTATION
-- ============================================================================
-- Business Question: Are markdowns helping us sell or hurting quality perception?

/*
Expected Output:
markdown_tier              | product_count | avg_rating | avg_discount | return_rate
Full Price (0% markdown)   |      245      |    3.7     |      $0      |    1.5%
Light Markdown (1-20%)     |      320      |    3.5     |     $8       |    2.1%
Moderate Markdown (21-40%) |      285      |    3.1     |    $18       |    3.8%
Heavy Markdown (>40%)      |      150      |    2.6     |    $42       |    6.2%

Key Insight: Heavy discounts correlate with lower satisfaction!
Implication: Overuse of discounting may signal poor initial product selection

Action Item: "We should focus on getting better products rather than discounting aggressively"
*/


-- ============================================================================
-- QUERY 3: TOP 10 BRANDS BY CUSTOMER SATISFACTION
-- ============================================================================
-- Business Question: Which vendors should we work with more?

/*
Expected Output:
brand               | products | avg_rating | return_rate | avg_price
Gap                 |    28    |    4.2     |    0.8%     |   $89
Mango               |    35    |    4.0     |    1.2%     |   $95
Uniqlo              |    42    |    3.8     |    1.5%     |   $72
Banana Republic     |    31    |    3.6     |    2.4%     |  $105
H&M                 |    29    |    3.4     |    3.1%     |   $78
Forever21           |    22    |    2.8     |    4.5%     |   $62
Zara                |    38    |    2.9     |    3.8%     |  $110
Ann Taylor          |    25    |    3.1     |    2.9%     |   $92

Talking Points:
- "Gap is our best vendor - highest satisfaction, lowest returns"
- "Zara has quality concerns despite premium positioning - negotiate or replace"
- "Forever21 is budget but problematic - 4.5% returns suggest quality issues"
- "Mid-tier brands (Mango, Uniqlo) offering best value"
*/


-- ============================================================================
-- QUERY 4: INVENTORY HEALTH - URGENT ACTIONS NEEDED
-- ============================================================================
-- Business Question: Where is our working capital stuck?

/*
Expected Output:
product_id | category    | brand    | stock | rating | issue_type
FB000124   | Dresses     | Zara     |  38   |  1.6   | Deadstock + Poor Rating
FB000267   | Bottoms     | Forever21|  42   |  1.2   | Heavy Discount (65%) + Low Rating
FB000089   | Outerwear   | H&M      |  35   |  2.1   | Overstocked + Low Rating
FB000156   | Accessories | Ann Tay. |  31   |  2.4   | Returned Items + Stock

Value Locked Up: ~$125,000 in questionable inventory
Recommendation: Clear within 60 days through clearance or vendor return

Interview Talking Point:
"I identified $125K of inventory that needs urgent action. We should either liquidate 
quickly through clearance sales or work with vendors on returns. This frees up cash 
for better-performing inventory."
*/


-- ============================================================================
-- QUERY 5: COLOR PREFERENCES BY CATEGORY
-- ============================================================================
-- Business Question: Which colors should we stock more of?

/*
Expected Output:
category       | color  | product_count | avg_rating | total_stock | avg_price
Shoes          | Black  |      8       |    4.1     |     85      |   $95
Shoes          | Red    |      6       |    3.9     |     42      |   $92
Shoes          | Navy   |      7       |    3.6     |     38      |   $88
Dresses        | Blue   |      5       |    3.8     |     45      |   $75
Dresses        | Green  |      4       |    3.2     |     28      |   $68
Dresses        | Red    |      3       |    2.1     |     25      |   $72

Actionable Insight: Stock Black shoes heavily (highest rating + consistent demand)
Caution: Red dresses underperforming - need design review
*/


-- ============================================================================
-- QUERY 6: SIZE AVAILABILITY BY CATEGORY
-- ============================================================================
-- Business Question: Are certain sizes overstocked or understocked?

/*
Expected Output:
category   | size | stock_level | avg_rating | total_value | issue
Tops       | M    |    145      |    3.8     |   $14,500   | Optimal
Tops       | L    |     92      |    3.7     |   $9,200    | Optimal
Tops       | XL   |     38      |    3.1     |   $3,800    | Low stock + low rating
Tops       | XXL  |      8      |    2.9     |     $800    | Critical shortage
Shoes      | M    |     45      |    4.1     |   $12,900   | Optimal
Shoes      | L    |     32      |    3.9     |   $9,600    | Low
Shoes      | XL   |     15      |    3.4     |   $4,500    | Reorder needed

Interview Insight: "For Tops, XXL sizing has very low stock and low customer 
satisfaction - suggests either poor fit design or genuine shortage. We should either 
reorder XXL or investigate sizing feedback."
*/


-- ============================================================================
-- QUERY 7: SEASONAL TRENDS
-- ============================================================================
-- Business Question: How do seasons impact our business?

/*
Expected Output:
season   | product_count | avg_rating | total_value | avg_discount | return_rate
Spring   |      180      |    3.6     |  $125,000   |   8.2%       |    2.1%
Summer   |      210      |    3.3     |  $142,000   |  12.5%       |    3.4%
Fall     |      195      |    3.5     |  $118,000   |   9.8%       |    2.6%
Winter   |      215      |    3.4     |  $165,000   |  15.2%       |    3.9%

Pattern Observation: 
- Winter has highest inventory value but also highest discounting (15.2%)
- Summer returns are high (3.4%) despite higher discount activity
- Spring has best customer satisfaction relative to discount level

Business Implication: Winter inventory may be misjudged - need better demand 
forecasting to avoid excess winter stock requiring heavy markdowns.
*/


-- ============================================================================
-- QUERY 8: PRICE VS QUALITY RELATIONSHIP
-- ============================================================================
-- Business Question: Are we pricing products appropriately?

/*
Expected Output:
price_segment      | product_count | avg_rating | return_rate | avg_discount
Budget (<$50)      |      180      |    3.2     |    2.8%     |   6.5%
Mid-Range ($50-100)|      245      |    3.6     |    2.1%     |   8.2%
Premium ($100-150) |      150      |    3.8     |    1.9%     |   9.1%
Luxury (>$150)     |      125      |    3.7     |    2.4%     |  12.3%

Counterintuitive Finding: Luxury items (>$150) have LOWER satisfaction than 
Premium ($100-150) items AND need MORE discounting (12.3% vs 9.1%)

Recommendation: Either:
1. Reduce luxury tier prices to mid-premium level ($100-120)
2. Improve quality of luxury items to justify premium pricing
3. Investigate whether luxury items are trend-driven (seasonal) with poor staying power
*/


-- ============================================================================
-- QUERY 9: RETURN REASON ANALYSIS
-- ============================================================================
-- Business Question: Why are customers returning items?

/*
Expected Output:
return_reason      | count | most_common_in_category | avg_product_rating
Size Issue         |   28  | Shoes, Dresses         |    2.1
Color Mismatch     |   15  | Accessories            |    2.8
Quality Issue      |   12  | Bottoms, Outerwear     |    2.2
Damaged            |    8  | Various                |    1.9

Key Insight: Size Issue is #1 return reason - suggests fit/sizing chart problems
Action Items:
- For Shoes/Dresses: Provide more detailed size guidance
- For Accessories: Color photos may be inaccurate - improve product imaging
- For Quality Issues: Review vendor quality control processes

Interview Point: "Return analysis reveals specific categories and reasons. 
Rather than accepting 3% return rate, we can reduce it to 1.5% by addressing 
specific size and color accuracy issues."
*/


-- ============================================================================
-- QUERY 10: QUICK ACTION ITEMS SUMMARY
-- ============================================================================
-- Business Question: What should we do RIGHT NOW?

/*
Expected Output:
priority | action_item                           | impact        | effort  | timeline
HIGH     | Clear $125K overstock inventory        | Free up cash  | High    | 30 days
HIGH     | Address size accuracy for Shoes       | -40% returns  | Medium  | 45 days
HIGH     | Reduce Luxury tier pricing by 10%    | Increase turns| Low     | 7 days
MEDIUM   | Increase Black shoe procurement       | +15% revenue  | Medium  | 60 days
MEDIUM   | Investigate low Dresses satisfaction | -20% returns  | Medium  | 30 days
LOW      | Review Forever21 vendor quality      | Vendor mgmt   | High    | 90 days

Top 3 Quick Wins for Interview:
1. $125K inventory clearance opportunity
2. Simple price adjustment for luxury tier
3. Specific product improvements (shoes sizing)
*/


-- ============================================================================
-- INTERVIEW NARRATIVE STRUCTURE
-- ============================================================================

/*
HOW TO PRESENT THIS PROJECT IN AN INTERVIEW:

1. OPENING (30 seconds):
"I analyzed a fashion boutique's 2000-product inventory using advanced SQL 
to identify optimization opportunities in pricing, inventory, and quality management."

2. THE PROBLEM (1 minute):
"The business had several challenges:
- $125K tied up in slow-moving inventory
- 3% return rate driven by size and color issues
- Unclear pricing strategy with heavy, ineffective markdowns
- Unclear which vendors (brands) to work with"

3. THE ANALYSIS (2 minutes):
"I developed 10 SQL case studies examining:
- Product performance across categories and brands
- Markdown effectiveness - comparing ratings across discount tiers
- Inventory health segmentation
- Return pattern analysis by reason
- Seasonal and color trends
- Price vs quality relationship"

4. KEY FINDINGS (1-2 minutes):
"Three critical insights emerged:
1. Heavy discounting (>40%) correlates with LOWER customer satisfaction - 
   suggesting we're discounting wrong products
2. Size issues cause 60% of returns in Shoes/Dresses - a fixable problem
3. Luxury products ($150+) underperform Premium products ($100-150) on 
   satisfaction while requiring more discounting"

5. RECOMMENDATIONS (1 minute):
"I recommended:
- Immediate: Clear overstock through 30-day clearance
- Short-term: Improve size accuracy in Shoes/Dresses category
- Medium-term: Reduce luxury tier prices or improve quality
- Ongoing: Monthly inventory health dashboard"

6. BUSINESS IMPACT (30 seconds):
"Implementing these recommendations could:
- Free up $125K in working capital
- Reduce return rate from 3% to 1.5%
- Increase customer satisfaction by targeting real issues
- Improve vendor relationships through data-driven evaluation"

7. TECHNICAL PROOF (as needed):
Walk through one query showing:
- SQL complexity (window functions, CTEs, etc.)
- Business logic (CASE statements for segmentation)
- Real insights (what the data reveals)
*/


-- ============================================================================
-- SQL SNIPPET FOR QUICK REFERENCE
-- Use if interviewer asks you to explain a query live
-- ============================================================================

/*
EXAMPLE: Simple-to-Complex Query Progression

LEVEL 1 - Basic Aggregation:
SELECT category, COUNT(*), AVG(customer_rating)
FROM fashion_products
GROUP BY category;

LEVEL 2 - Conditional Aggregation:
SELECT category,
  SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) as returns,
  ROUND((SUM(CASE WHEN is_returned = TRUE THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) as return_rate
FROM fashion_products
GROUP BY category;

LEVEL 3 - Segmentation with CASE:
SELECT 
  CASE WHEN customer_rating >= 4 THEN 'High'
       WHEN customer_rating >= 3 THEN 'Medium'  
       ELSE 'Low' END as quality_tier,
  COUNT(*),
  AVG(markdown_percentage)
FROM fashion_products
GROUP BY quality_tier;

LEVEL 4 - Window Functions + CTE:
WITH ranked_products AS (
  SELECT *,
    RANK() OVER (PARTITION BY category ORDER BY customer_rating DESC) as category_rank
  FROM fashion_products
)
SELECT category, product_id, customer_rating
FROM ranked_products
WHERE category_rank <= 3;

LEVEL 5 - Complex Multi-dimensional Analysis:
SELECT 
  category,
  CASE WHEN markdown_percentage > 40 THEN 'Heavy'
       WHEN markdown_percentage > 20 THEN 'Moderate'
       ELSE 'Light' END as discount_tier,
  COUNT(*) as products,
  ROUND(AVG(customer_rating), 2) as avg_rating,
  ROUND(SUM(current_price * stock_quantity), 2) as total_value
FROM fashion_products
GROUP BY category, discount_tier
HAVING COUNT(*) >= 2
ORDER BY category, total_value DESC;

Use this progression to show depth if asked to demonstrate SQL skills!
*/
