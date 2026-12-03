-- =========================================================
-- 03_constraints.sql — FOREIGN KEY және CHECK шектеулері
-- =========================================================

ALTER TABLE destinations
    ADD CONSTRAINT fk_dest_country FOREIGN KEY (country_id) REFERENCES countries(country_id);

ALTER TABLE tour_packages
    ADD CONSTRAINT fk_pkg_dest FOREIGN KEY (destination_id) REFERENCES destinations(destination_id),
    ADD CONSTRAINT chk_pkg_duration CHECK (duration_days > 0),
    ADD CONSTRAINT chk_pkg_price CHECK (base_price >= 0);

ALTER TABLE hotels
    ADD CONSTRAINT fk_hotel_dest FOREIGN KEY (destination_id) REFERENCES destinations(destination_id),
    ADD CONSTRAINT chk_hotel_rate CHECK (nightly_rate >= 0);

ALTER TABLE flights
    ADD CONSTRAINT fk_flight_dest FOREIGN KEY (destination_id) REFERENCES destinations(destination_id),
    ADD CONSTRAINT chk_flight_price CHECK (ticket_price >= 0);

ALTER TABLE transport
    ADD CONSTRAINT fk_transport_dest FOREIGN KEY (destination_id) REFERENCES destinations(destination_id),
    ADD CONSTRAINT chk_transport_capacity CHECK (capacity > 0),
    ADD CONSTRAINT chk_transport_rate CHECK (daily_rate >= 0);

ALTER TABLE transport
    DROP CONSTRAINT IF EXISTS transport_transport_type_check;

ALTER TABLE transport
    ADD CONSTRAINT transport_transport_type_check
    CHECK (transport_type IN ('Трансфер', 'Ұшақ', 'Пойыз', 'Жеке көлік', 'Автобус', 'Яхта'));

ALTER TABLE tours
    ADD CONSTRAINT fk_tour_pkg FOREIGN KEY (package_id) REFERENCES tour_packages(package_id),
    ADD CONSTRAINT fk_tour_hotel FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id),
    ADD CONSTRAINT fk_tour_flight FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
    ADD CONSTRAINT fk_tour_guide FOREIGN KEY (guide_id) REFERENCES guides(guide_id),
    ADD CONSTRAINT fk_tour_transport FOREIGN KEY (transport_id) REFERENCES transport(transport_id),
    ADD CONSTRAINT chk_tour_dates CHECK (end_date >= start_date),
    ADD CONSTRAINT chk_tour_price CHECK (price >= 0);

ALTER TABLE tours
    DROP CONSTRAINT IF EXISTS tours_tour_status_check;

ALTER TABLE tours
    ADD CONSTRAINT tours_tour_status_check
    CHECK (tour_status IN ('Белсенді', 'Аяқталған', 'Күтілуде', 'Тоқтатылған'));

ALTER TABLE bookings
    ADD CONSTRAINT fk_booking_client FOREIGN KEY (client_id) REFERENCES clients(client_id),
    ADD CONSTRAINT fk_booking_tour FOREIGN KEY (tour_id) REFERENCES tours(tour_id),
    ADD CONSTRAINT fk_booking_discount FOREIGN KEY (discount_id) REFERENCES discounts(discount_id),
    ADD CONSTRAINT chk_booking_participants CHECK (participants_count > 0);

ALTER TABLE booking_participants
    ADD CONSTRAINT fk_participant_booking FOREIGN KEY (booking_id) REFERENCES bookings(booking_id);

ALTER TABLE payments
    ADD CONSTRAINT fk_payment_booking FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    ADD CONSTRAINT chk_payment_amount CHECK (amount >= 0);

ALTER TABLE insurance
    ADD CONSTRAINT fk_insurance_booking FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    ADD CONSTRAINT chk_insurance_cost CHECK (insurance_cost >= 0);

ALTER TABLE reviews
    ADD CONSTRAINT fk_review_client FOREIGN KEY (client_id) REFERENCES clients(client_id),
    ADD CONSTRAINT fk_review_tour FOREIGN KEY (tour_id) REFERENCES tours(tour_id),
    ADD CONSTRAINT chk_review_rating CHECK (rating BETWEEN 1 AND 5);
