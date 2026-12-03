-- =========================================================
-- 04_joins.sql — INNER, LEFT, RIGHT және FULL OUTER JOIN
-- =========================================================

-- Клиенттің брондаулары мен төлемдерін біріктіру (LEFT JOIN)
SELECT
    cl.client_id,
    cl.full_name,
    COUNT(DISTINCT b.booking_id) AS bookings_count,
    COALESCE(SUM(DISTINCT b.total_amount), 0) AS total_bookings_amount,
    COALESCE(SUM(p.amount), 0) AS total_payments_amount
FROM clients cl
LEFT JOIN bookings b ON b.client_id = cl.client_id
LEFT JOIN payments p ON p.booking_id = b.booking_id
GROUP BY cl.client_id, cl.full_name
ORDER BY cl.client_id;

-- Брондауы жоқ клиенттер (LEFT JOIN + IS NULL)
SELECT
    cl.client_id,
    cl.full_name,
    cl.city
FROM clients cl
LEFT JOIN bookings b ON b.client_id = cl.client_id
WHERE b.booking_id IS NULL;

-- Клиенттер мен брондауларды FULL OUTER JOIN арқылы салыстыру
SELECT
    cl.client_id,
    cl.full_name,
    b.booking_id,
    b.total_amount,
    CASE
        WHEN cl.client_id IS NOT NULL AND b.booking_id IS NULL     THEN 'Бронь жасамаған'
        WHEN cl.client_id IS NOT NULL AND b.booking_id IS NOT NULL THEN 'Бронь бар'
        ELSE 'Клиент табылмады'
    END AS booking_status_label
FROM clients cl
FULL OUTER JOIN bookings b ON b.client_id = cl.client_id
ORDER BY cl.client_id NULLS LAST, b.booking_id NULLS LAST;
