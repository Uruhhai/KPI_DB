-- 1. Обчислити середню ціну продажу за типом нерухомості
SELECT pt.name as property_type, AVG(s.sale_price) as average_price
FROM sales s
         JOIN properties p ON s.property_id = p.id
         JOIN property_types pt ON p.type_id = pt.id
GROUP BY pt.name;

-- 2. Знайти агентів з найбільшою кількістю успішних продажів за останній рік
SELECT a.full_name, COUNT(s.id) as sales_count
FROM agents a
         JOIN sales s ON a.id = s.agent_id
WHERE s.sale_date >= CURRENT_DATE - INTERVAL '1 year'
GROUP BY a.full_name
ORDER BY sales_count DESC;

-- 3. Обчислити середній час на ринку до продажу
SELECT AVG(s.sale_date - p.created_at::date) as avg_days_on_market
FROM sales s
         JOIN properties p ON s.property_id = p.id;

-- 4. Визначити нерухомість з багатьма оглядами (більше 1), але без продажу
WITH popular_properties AS (
    SELECT property_id, COUNT(*) as viewings_count
    FROM viewings
    GROUP BY property_id
    HAVING COUNT(*) > 1
)
SELECT p.address, p.price, pp.viewings_count
FROM properties p
         JOIN popular_properties pp ON p.id = pp.property_id
         LEFT JOIN sales s ON p.id = s.property_id
WHERE s.id IS NULL;