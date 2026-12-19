-- PRODUCT ANALYTICS PROJECT
-- SQL Analysis
-- Database: Product Analytics Dashboard

-- 1. Total number of users
SELECT COUNT(*) AS total_users
FROM users;

-- 2. Users by marketing channel
SELECT
    acquisition_channel,
    COUNT(*) AS total_signups
FROM users
GROUP BY acquisition_channel
ORDER BY total_signups DESC;

-- 3. Number of paying customers
SELECT COUNT(*) AS paying_customers
FROM users
WHERE converted_to_paid = 'Yes';

-- 4. Conversion rate by marketing channel
SELECT
    acquisition_channel,
    COUNT(*) AS total_signups,
    SUM(CASE WHEN converted_to_paid = 'Yes' THEN 1 ELSE 0 END) AS paid_customers,
    ROUND(
        100.0 * SUM(CASE WHEN converted_to_paid = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        1
    ) AS conversion_rate
FROM users
GROUP BY acquisition_channel;
-- 5. Total company revenue
SELECT SUM(revenue) AS total_revenue
FROM revenue;

-- 6. Revenue by subscription plan
SELECT
    subscription_plan,
    COUNT(*) AS customers,
    SUM(revenue) AS total_revenue
FROM revenue
GROUP BY subscription_plan;

-- 7. Average revenue per customer
SELECT ROUND(AVG(revenue), 2) AS average_revenue
FROM revenue;

-- 8. Revenue by marketing channel
SELECT
    users.acquisition_channel,
    COUNT(revenue.user_id) AS paying_customers,
    SUM(revenue.revenue) AS total_revenue
FROM users
JOIN revenue
    ON users.user_id = revenue.user_id
GROUP BY users.acquisition_channel
ORDER BY total_revenue DESC;

-- 9. Feature usage analysis
SELECT
    feature,
    COUNT(*) AS total_activities
FROM activity
GROUP BY feature
ORDER BY total_activities DESC;

-- 10. Top 3 paying customers
SELECT *
FROM revenue
ORDER BY revenue DESC
LIMIT 3;

-- 11. Percentage of revenue from Pro subscriptions
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN subscription_plan = 'Pro' THEN revenue ELSE 0 END)
        / SUM(revenue),
        1
    ) AS pro_revenue_percentage
FROM revenue;

-- 12. Average revenue per paying customer by marketing channel
SELECT
    users.acquisition_channel,
    ROUND(AVG(revenue.revenue), 2) AS average_revenue
FROM users
JOIN revenue
    ON users.user_id = revenue.user_id
GROUP BY users.acquisition_channel
ORDER BY average_revenue DESC;
