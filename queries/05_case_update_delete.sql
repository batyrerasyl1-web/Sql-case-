-- =========================================================
-- 05_case_update_delete.sql — transport және tours локализациясы, UPDATE, ALTER, DROP
-- =========================================================

-- 1. transport шектеуін уақытша ескі және жаңа мәндерді қабылдайтын етіп өзгерту
ALTER TABLE transport
DROP CONSTRAINT IF EXISTS transport_transport_type_check;

ALTER TABLE transport
ADD CONSTRAINT transport_transport_type_check
CHECK (
    transport_type IN (
        'Трансфер', 'Яхта', 'Пойыз', 'Жеке көлік', 'Автобус', 'Ұшақ',
        'Transfer', 'Yacht', 'Train', 'Private Car', 'Bus', 'Plane', 'Flight'
    )
);

-- 2. transport мәндерін қазақшаға толық ауыстыру және кейбіріне 'Ұшақ' қою
WITH kz_transport(idx, kz_type, kz_provider) AS (
    VALUES
        (1, 'Трансфер',   'СапарТранс'),
        (2, 'Ұшақ',       'Air Astana Экспресс'),
        (3, 'Пойыз',      'ТемірЖол Экспресс'),
        (4, 'Жеке көлік', 'АстанаАвто Сервис'),
        (5, 'Автобус',    'ҚазақТур Транспорт')
)
UPDATE transport tr
SET
    transport_type = CASE
        WHEN tr.transport_id IN (2, 7, 12) THEN 'Ұшақ'
        ELSE kt.kz_type
    END,
    provider_name = CASE
        WHEN tr.transport_id = 2  THEN 'Air Astana Экспресс №' || tr.transport_id
        WHEN tr.transport_id = 7  THEN 'FlyArystan Чартер №' || tr.transport_id
        WHEN tr.transport_id = 12 THEN 'SCAT Әуе Желілері №' || tr.transport_id
        ELSE kt.kz_provider || ' №' || tr.transport_id
    END
FROM kz_transport kt
WHERE ((tr.transport_id - 1) % 5) + 1 = kt.idx;

-- 3. transport үшін тек қазақша CHECK шектеуін бекіту
ALTER TABLE transport
DROP CONSTRAINT IF EXISTS transport_transport_type_check;

ALTER TABLE transport
ADD CONSTRAINT transport_transport_type_check
CHECK (transport_type IN ('Трансфер', 'Ұшақ', 'Пойыз', 'Жеке көлік', 'Автобус', 'Яхта'));

-- 4. tours_tour_status_check шектеуін реттеу және tour_status бағанын қазақшаға ауыстыру
ALTER TABLE tours
DROP CONSTRAINT IF EXISTS tours_tour_status_check;

ALTER TABLE tours
ADD CONSTRAINT tours_tour_status_check
CHECK (
    tour_status IN (
        'Белсенді', 'Аяқталған', 'Күтілуде', 'Тоқтатылған',
        'Active', 'Completed', 'Planned', 'Cancelled', 'Open', 'Closed', 'Scheduled'
    )
);

UPDATE tours
SET tour_status = CASE ((tour_id - 1) % 3)
    WHEN 0 THEN 'Белсенді'
    WHEN 1 THEN 'Аяқталған'
    ELSE 'Күтілуде'
END;

ALTER TABLE tours
DROP CONSTRAINT IF EXISTS tours_tour_status_check;

ALTER TABLE tours
ADD CONSTRAINT tours_tour_status_check
CHECK (tour_status IN ('Белсенді', 'Аяқталған', 'Күтілуде', 'Тоқтатылған'));

-- 5. Уақытша кесте құру және DROP TABLE IF EXISTS
CREATE TABLE IF NOT EXISTS temp_tour_notes (
    note_id SERIAL PRIMARY KEY,
    note_text VARCHAR(150)
);

INSERT INTO temp_tour_notes (note_text) VALUES ('Тест жазбасы');

DROP TABLE IF EXISTS temp_tour_notes;
