-- =========================================================
-- 02_filtering.sql — Сүзу (WHERE, IN, LIKE, BETWEEN, CASE)
-- =========================================================

SELECT
    t.tour_id,
    tp.package_name,
    co.country_name,
    TO_CHAR(t.price, 'FM999,999,999.00') || ' т' AS price_kz,
    CASE
        WHEN t.price >= 700000 THEN 'Премиум тур'
        WHEN t.price >= 450000 THEN 'Орташа сегмент'
        ELSE 'Эконом тур'
    END AS price_segment,
    t.tour_status
FROM tours t
JOIN tour_packages tp ON tp.package_id = t.package_id
JOIN destinations d ON d.destination_id = tp.destination_id
JOIN countries co ON co.country_id = d.country_id
WHERE t.price BETWEEN 300000 AND 900000
  AND t.tour_status IN ('Белсенді', 'Күтілуде')
ORDER BY t.price DESC;

SELECT
    cl.client_id,
    cl.full_name,
    cl.city
FROM clients cl
WHERE cl.city IN ('Алматы', 'Астана', 'Шымкент')
  AND cl.full_name LIKE 'А%'
ORDER BY cl.city, cl.full_name;
