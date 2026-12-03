-- =========================================================
-- 01_basic_queries.sql — Кестелерді тексеру және бағандарды көру
-- =========================================================

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'tours'
ORDER BY ordinal_position;

SELECT
    tr.transport_id AS "ID",
    co.country_name AS "Ел",
    d.city_or_resort AS "Бағыт",
    tr.transport_type AS "Көлік түрі",
    tr.provider_name AS "Тасымалдаушы",
    tr.capacity AS "Сыйымдылығы",
    TO_CHAR(tr.daily_rate, 'FM999,999,999.00') || ' т' AS "Тәулік бағасы"
FROM transport tr
JOIN destinations d ON d.destination_id = tr.destination_id
JOIN countries co ON co.country_id = d.country_id
ORDER BY tr.transport_id;

SELECT
    t.tour_id AS "Тур ID",
    tp.package_name AS "Турпакет",
    co.country_name AS "Ел",
    d.city_or_resort AS "Бағыт",
    g.full_name AS "Гид",
    t.start_date AS "Басталу күні",
    t.end_date AS "Аяқталу күні",
    TO_CHAR(COALESCE(t.price, tp.base_price), 'FM999,999,999.00') || ' т' AS "Тур бағасы",
    t.tour_status AS "Күйі"
FROM tours t
JOIN tour_packages tp ON tp.package_id = t.package_id
JOIN destinations d ON d.destination_id = tp.destination_id
JOIN countries co ON co.country_id = d.country_id
LEFT JOIN guides g ON g.guide_id = t.guide_id
ORDER BY t.tour_id;
