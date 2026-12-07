SELECT
    category,
    COUNT(*) AS total_customers,
    SUM(purchase_amount_usd) AS total_purchase_value,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_purchase_amount
FROM customers
GROUP BY category
ORDER BY total_purchase_value DESC;

SELECT
    category,
    COUNT(*) AS total_customers,

    SUM(purchase_amount_usd) AS total_purchase_value,

    ROUND(
        SUM(purchase_amount_usd) * 100.0 /
        SUM(SUM(purchase_amount_usd)) OVER (),
        2
    ) AS purchase_value_percentage

FROM customers

GROUP BY category

ORDER BY purchase_value_percentage DESC;


SELECT
    CASE
        WHEN purchase_amount_usd < 40 THEN 'Low Spender'
        WHEN purchase_amount_usd <= 70 THEN 'Medium Spender'
        ELSE 'High Spender'
    END AS spending_segment,

    COUNT(*) AS customer_count,

    ROUND(AVG(purchase_amount_usd), 2) AS avg_purchase_amount,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage

FROM customers

GROUP BY spending_segment

ORDER BY avg_purchase_amount;


SELECT
    subscription_status,

    COUNT(*) AS customer_count,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    ROUND(SUM(purchase_amount_usd), 2)
        AS total_purchase_value,

    ROUND(AVG(previous_purchases), 2)
        AS avg_previous_purchases

FROM customers

GROUP BY subscription_status

ORDER BY avg_purchase_amount DESC;

SELECT
    discount_applied,

    COUNT(*) AS customer_count,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    ROUND(SUM(purchase_amount_usd), 2)
        AS total_purchase_value,

    ROUND(AVG(previous_purchases), 2)
        AS avg_previous_purchases

FROM customers

GROUP BY discount_applied

ORDER BY avg_purchase_amount DESC;


SELECT
    frequency_of_purchases,

    COUNT(*) AS customer_count,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    ROUND(AVG(previous_purchases), 2)
        AS avg_previous_purchases

FROM customers

GROUP BY frequency_of_purchases

ORDER BY customer_count DESC;



WITH category_analysis AS (
    SELECT
        category,
        COUNT(*) AS customer_count,
        ROUND(AVG(purchase_amount_usd), 2)
            AS avg_purchase_amount,
        SUM(purchase_amount_usd)
            AS total_purchase_value
    FROM customers
    GROUP BY category
)

SELECT
    category,
    customer_count,
    avg_purchase_amount,
    total_purchase_value,

    RANK() OVER (
        ORDER BY avg_purchase_amount DESC
    ) AS average_purchase_rank

FROM category_analysis
ORDER BY average_purchase_rank;


WITH product_analysis AS (
    SELECT
        item_purchased,
        category,
        COUNT(*) AS purchase_count,
        SUM(purchase_amount_usd) AS total_purchase_value,
        ROUND(AVG(purchase_amount_usd), 2)
            AS avg_purchase_amount
    FROM customers
    GROUP BY item_purchased, category
),

product_ranking AS (
    SELECT
        *,
        RANK() OVER (
            ORDER BY total_purchase_value DESC
        ) AS product_rank
    FROM product_analysis
)

SELECT *
FROM product_ranking
WHERE product_rank <= 5
ORDER BY product_rank;



SELECT
    item_purchased,
    category,

    COUNT(review_rating) AS total_reviews,

    ROUND(AVG(review_rating), 2) AS avg_rating,

    ROUND(
        MIN(review_rating), 2
    ) AS lowest_rating,

    ROUND(
        MAX(review_rating), 2
    ) AS highest_rating

FROM customers

GROUP BY item_purchased, category

HAVING COUNT(review_rating) >= 100

ORDER BY avg_rating DESC;



WITH product_analysis AS (
    SELECT
        item_purchased,
        category,

        COUNT(*) AS purchase_count,

        ROUND(AVG(purchase_amount_usd), 2)
            AS avg_purchase_amount,

        ROUND(AVG(review_rating), 2)
            AS avg_rating

    FROM customers

    GROUP BY item_purchased, category
)

SELECT
    item_purchased,
    category,
    purchase_count,
    avg_purchase_amount,
    avg_rating

FROM product_analysis

WHERE avg_rating < (
    SELECT AVG(review_rating)
    FROM customers
)

ORDER BY avg_purchase_amount DESC;


WITH product_analysis AS (
    SELECT
        item_purchased,
        category,
        COUNT(*) AS purchase_count,
        ROUND(AVG(purchase_amount_usd), 2)
            AS avg_purchase_amount,
        ROUND(AVG(review_rating), 2)
            AS avg_rating
    FROM customers
    GROUP BY item_purchased, category
),

benchmarks AS (
    SELECT
        AVG(purchase_amount_usd) AS overall_avg_purchase,
        AVG(review_rating) AS overall_avg_rating
    FROM customers
)

SELECT
    p.item_purchased,
    p.category,
    p.purchase_count,
    p.avg_purchase_amount,
    p.avg_rating,

    CASE
        WHEN p.avg_purchase_amount >= b.overall_avg_purchase
         AND p.avg_rating >= b.overall_avg_rating
            THEN 'High Purchase - High Rating'

        WHEN p.avg_purchase_amount >= b.overall_avg_purchase
         AND p.avg_rating < b.overall_avg_rating
            THEN 'High Purchase - Low Rating'

        WHEN p.avg_purchase_amount < b.overall_avg_purchase
         AND p.avg_rating >= b.overall_avg_rating
            THEN 'Low Purchase - High Rating'

        ELSE 'Low Purchase - Low Rating'
    END AS product_segment

FROM product_analysis p
CROSS JOIN benchmarks b

ORDER BY product_segment, p.avg_purchase_amount DESC;

WITH product_analysis AS (
    SELECT
        category,
        item_purchased,

        COUNT(*) AS purchase_count,

        ROUND(AVG(purchase_amount_usd), 2)
            AS avg_purchase_amount,

        ROUND(AVG(review_rating), 2)
            AS avg_rating

    FROM customers

    GROUP BY category, item_purchased
),

category_ranking AS (
    SELECT
        *,

        RANK() OVER (
            PARTITION BY category
            ORDER BY avg_purchase_amount DESC
        ) AS category_rank

    FROM product_analysis
)

SELECT *
FROM category_ranking
WHERE category_rank <= 3
ORDER BY category, category_rank;


WITH customer_ranking AS (
    SELECT
        customer_id,
        age,
        gender,
        category,
        item_purchased,
        purchase_amount_usd,
        subscription_status,
        previous_purchases,

        RANK() OVER (
            ORDER BY purchase_amount_usd DESC
        ) AS purchase_rank

    FROM customers
)

SELECT *
FROM customer_ranking
WHERE purchase_rank <= 10
ORDER BY purchase_rank;



WITH customer_ranking AS (
    SELECT
        customer_id,
        age,
        gender,
        category,
        item_purchased,
        purchase_amount_usd,
        subscription_status,
        previous_purchases,

        ROW_NUMBER() OVER (
            ORDER BY
                purchase_amount_usd DESC,
                previous_purchases DESC,
                customer_id ASC
        ) AS purchase_rank

    FROM customers
)

SELECT *
FROM customer_ranking
WHERE purchase_rank <= 10
ORDER BY purchase_rank;


WITH customer_quartiles AS (
    SELECT
        customer_id,
        age,
        gender,
        purchase_amount_usd,
        previous_purchases,

        NTILE(4) OVER (
            ORDER BY
                purchase_amount_usd ASC,
                customer_id ASC
        ) AS spending_quartile

    FROM customers
)

SELECT
    spending_quartile,

    COUNT(*) AS customer_count,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    MIN(purchase_amount_usd)
        AS minimum_purchase,

    MAX(purchase_amount_usd)
        AS maximum_purchase

FROM customer_quartiles

GROUP BY spending_quartile

ORDER BY spending_quartile;


WITH customer_quartiles AS (
    SELECT
        customer_id,
        purchase_amount_usd,
        previous_purchases,

        NTILE(4) OVER (
            ORDER BY
                purchase_amount_usd ASC,
                customer_id ASC
        ) AS spending_quartile

    FROM customers
)

SELECT
    spending_quartile,

    COUNT(*) AS customer_count,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    ROUND(AVG(previous_purchases), 2)
        AS avg_previous_purchases,

    MIN(previous_purchases)
        AS minimum_previous_purchases,

    MAX(previous_purchases)
        AS maximum_previous_purchases

FROM customer_quartiles

GROUP BY spending_quartile

ORDER BY spending_quartile;

WITH quartiles AS (
    SELECT
        customer_id,
        previous_purchases,
        NTILE(4) OVER (
            ORDER BY purchase_amount_usd, customer_id
        ) AS spending_quartile
    FROM customers
)
SELECT
    spending_quartile,
    COUNT(*) AS customer_count,
    ROUND(AVG(previous_purchases), 2) AS avg_previous_purchases,
    MIN(previous_purchases) AS minimum_previous_purchases,
    MAX(previous_purchases) AS maximum_previous_purchases
FROM quartiles
GROUP BY spending_quartile
ORDER BY spending_quartile;


SELECT
    ROUND(
        CORR(
            purchase_amount_usd,
            previous_purchases
        )::NUMERIC,
        4
    ) AS purchase_previous_correlation

FROM customers;


SELECT
    gender,
    subscription_status,

    COUNT(*) AS customer_count,

    ROUND(AVG(age), 1) AS avg_age,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    ROUND(AVG(previous_purchases), 2)
        AS avg_previous_purchases,

    ROUND(AVG(review_rating), 2)
        AS avg_review_rating

FROM customers

GROUP BY gender, subscription_status

ORDER BY gender, subscription_status;



SELECT
    gender,
    subscription_status,
    COUNT(*) AS customer_count

FROM customers

GROUP BY gender, subscription_status

ORDER BY gender, subscription_status;



SELECT
    gender,
    COUNT(*) AS customer_count,

    COUNT(*) FILTER (
        WHERE subscription_status = 'Yes'
    ) AS subscribers,

    ROUND(
        COUNT(*) FILTER (
            WHERE subscription_status = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS subscription_percentage

FROM customers

GROUP BY gender
ORDER BY gender;


SELECT
    season,
    category,
    COUNT(*) AS customer_count,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_purchase,
    SUM(purchase_amount_usd) AS total_purchase_value

FROM customers

GROUP BY season, category

ORDER BY season, total_purchase_value DESC;

SELECT
    payment_method,
    COUNT(*) AS customer_count,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    SUM(purchase_amount_usd)
        AS total_purchase_value

FROM customers

GROUP BY payment_method

ORDER BY customer_count DESC;


SELECT
    shipping_type,
    COUNT(*) AS customer_count,

    ROUND(AVG(review_rating), 2) AS avg_rating,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    ROUND(
        COUNT(review_rating) * 100.0 / COUNT(*),
        2
    ) AS rating_availability_percentage

FROM customers

GROUP BY shipping_type

ORDER BY avg_rating DESC;


SELECT
    COUNT(*) AS total_customers,

    ROUND(SUM(purchase_amount_usd), 2)
        AS total_recorded_purchase_value,

    ROUND(AVG(purchase_amount_usd), 2)
        AS avg_purchase_amount,

    ROUND(AVG(age), 1)
        AS avg_customer_age,

    ROUND(AVG(review_rating), 2)
        AS avg_review_rating,

    COUNT(*) FILTER (
        WHERE subscription_status = 'Yes'
    ) AS subscribed_customers,

    ROUND(
        COUNT(*) FILTER (
            WHERE subscription_status = 'Yes'
        ) * 100.0 / COUNT(*),
        2
    ) AS subscription_percentage,

    COUNT(*) FILTER (
        WHERE review_rating IS NULL
    ) AS missing_reviews

FROM customers;