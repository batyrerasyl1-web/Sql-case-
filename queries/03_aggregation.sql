-- =========================================================
-- 03_aggregation.sql — Агрегаттау, GROUP BY және HAVING
-- =========================================================

SELECT
    co.country_name AS "Ел",
    COUNT(b.booking_id) AS "Бронь саны",
    SUM(b.participants_count) AS "Туристер саны",
    TO_CHAR(SUM(b.total_amount), 'FM999,999,999.00') || ' т' AS "Жалпы табыс",
    TO_CHAR(ROUND(AVG(b.total_amount), 2), 'FM999,999,999.00') || ' т' AS "Орташа чек"
FROM bookings b
JOIN tours t ON t.tour_id = b.tour_id
JOIN tour_packages tp ON tp.package_id = t.package_id
JOIN destinations d ON d.destination_id = tp.destination_id
JOIN countries co ON co.country_id = d.country_id
GROUP BY co.country_name
HAVING SUM(b.total_amount) > 500000
ORDER BY SUM(b.total_amount) DESC;

SELECT
    tr.transport_type AS "Көлік түрі",
    COUNT(tr.transport_id) AS "Көлік саны",
    SUM(tr.capacity) AS "Жалпы сыйымдылық",
    TO_CHAR(ROUND(AVG(tr.daily_rate), 2), 'FM999,999,999.00') || ' т' AS "Орташа тәулік бағасы"
FROM transport tr
GROUP BY tr.transport_type
HAVING COUNT(tr.transport_id) >= 1
ORDER BY AVG(tr.daily_rate) DESC;
