-- =========================================================
-- 06_business_analysis.sql — Case 14 аналитикалық есептері
-- =========================================================

-- 1. Ең сұранысқа ие елдер мен бағыттар
SELECT
    co.country_name AS "Ел",
    d.city_or_resort AS "Бағыт",
    COUNT(b.booking_id) AS "Бронь саны",
    SUM(b.participants_count) AS "Саяхатшы саны",
    TO_CHAR(SUM(b.total_amount), 'FM999,999,999.00') || ' т' AS "Түскен табыс"
FROM destinations d
JOIN countries co ON co.country_id = d.country_id
LEFT JOIN tour_packages tp ON tp.destination_id = d.destination_id
LEFT JOIN tours t ON t.package_id = tp.package_id
LEFT JOIN bookings b ON b.tour_id = t.tour_id
GROUP BY co.country_name, d.city_or_resort
ORDER BY COUNT(b.booking_id) DESC, SUM(b.total_amount) DESC NULLS LAST;

-- 2. Рентабельді турлар (тур бағасы мен өзіндік құн компоненттерін салыстыру)
SELECT
    t.tour_id AS "Тур ID",
    tp.package_name AS "Турпакет",
    t.tour_status AS "Күйі",
    TO_CHAR(t.price, 'FM999,999,999.00') || ' т' AS "Тур бағасы",
    TO_CHAR(
        COALESCE(h.nightly_rate * tp.duration_days, 0) +
        COALESCE(f.ticket_price, 0) +
        COALESCE(g.daily_fee * tp.duration_days, 0) +
        COALESCE(tr.daily_rate, 0),
        'FM999,999,999.00'
    ) || ' т' AS "Шартты шығын",
    CASE
        WHEN t.price > (
            COALESCE(h.nightly_rate * tp.duration_days, 0) +
            COALESCE(f.ticket_price, 0) +
            COALESCE(g.daily_fee * tp.duration_days, 0) +
            COALESCE(tr.daily_rate, 0)
        ) THEN 'Рентабельді'
        ELSE 'Тексеру керек'
    END AS "Тиімділік"
FROM tours t
JOIN tour_packages tp ON tp.package_id = t.package_id
LEFT JOIN hotels h ON h.hotel_id = t.hotel_id
LEFT JOIN flights f ON f.flight_id = t.flight_id
LEFT JOIN guides g ON g.guide_id = t.guide_id
LEFT JOIN transport tr ON tr.transport_id = t.transport_id
ORDER BY t.tour_id;

-- 3. Клиенттердің маусымдық белсенділігі
SELECT
    d.season AS "Маусым",
    COUNT(b.booking_id) AS "Бронь саны",
    SUM(b.participants_count) AS "Қатысушылар саны",
    TO_CHAR(COALESCE(SUM(b.total_amount), 0), 'FM999,999,999.00') || ' т' AS "Маусымдық айналым"
FROM destinations d
LEFT JOIN tour_packages tp ON tp.destination_id = d.destination_id
LEFT JOIN tours t ON t.package_id = tp.package_id
LEFT JOIN bookings b ON b.tour_id = t.tour_id
GROUP BY d.season
ORDER BY SUM(b.total_amount) DESC NULLS LAST;
