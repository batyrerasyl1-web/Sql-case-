-- =========================================================
-- 01_create_tables.sql — Case 14: Travel Agency (15 кесте)
-- =========================================================

DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS booking_participants CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS insurance CASCADE;
DROP TABLE IF EXISTS bookings CASCADE;
DROP TABLE IF EXISTS tours CASCADE;
DROP TABLE IF EXISTS tour_packages CASCADE;
DROP TABLE IF EXISTS hotels CASCADE;
DROP TABLE IF EXISTS flights CASCADE;
DROP TABLE IF EXISTS transport CASCADE;
DROP TABLE IF EXISTS guides CASCADE;
DROP TABLE IF EXISTS destinations CASCADE;
DROP TABLE IF EXISTS countries CASCADE;
DROP TABLE IF EXISTS clients CASCADE;
DROP TABLE IF EXISTS discounts CASCADE;

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30),
    city VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE countries (
    country_id SERIAL PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL UNIQUE,
    visa_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE destinations (
    destination_id SERIAL PRIMARY KEY,
    country_id INTEGER NOT NULL,
    city_or_resort VARCHAR(120) NOT NULL,
    season VARCHAR(50)
);

CREATE TABLE tour_packages (
    package_id SERIAL PRIMARY KEY,
    destination_id INTEGER NOT NULL,
    package_name VARCHAR(150) NOT NULL,
    duration_days INTEGER NOT NULL,
    base_price NUMERIC(12,2) NOT NULL
);

CREATE TABLE hotels (
    hotel_id SERIAL PRIMARY KEY,
    destination_id INTEGER NOT NULL,
    hotel_name VARCHAR(150) NOT NULL,
    stars INTEGER,
    nightly_rate NUMERIC(12,2) NOT NULL
);

CREATE TABLE flights (
    flight_id SERIAL PRIMARY KEY,
    destination_id INTEGER NOT NULL,
    airline VARCHAR(100) NOT NULL,
    flight_code VARCHAR(30) NOT NULL,
    departure_date DATE NOT NULL,
    ticket_price NUMERIC(12,2) NOT NULL
);

CREATE TABLE guides (
    guide_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    language VARCHAR(50),
    daily_fee NUMERIC(12,2) NOT NULL,
    rating NUMERIC(2,1) DEFAULT 5.0
);

CREATE TABLE transport (
    transport_id SERIAL PRIMARY KEY,
    destination_id INTEGER NOT NULL,
    transport_type VARCHAR(50) NOT NULL,
    provider_name VARCHAR(150) NOT NULL,
    capacity INTEGER NOT NULL,
    daily_rate NUMERIC(12,2) NOT NULL
);

CREATE TABLE tours (
    tour_id SERIAL PRIMARY KEY,
    package_id INTEGER NOT NULL,
    hotel_id INTEGER,
    flight_id INTEGER,
    guide_id INTEGER,
    transport_id INTEGER,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    price NUMERIC(12,2) NOT NULL,
    tour_status VARCHAR(50) NOT NULL DEFAULT 'Белсенді'
);

CREATE TABLE discounts (
    discount_id SERIAL PRIMARY KEY,
    code VARCHAR(40) UNIQUE NOT NULL,
    discount_percent NUMERIC(5,2) NOT NULL,
    valid_until DATE
);

CREATE TABLE bookings (
    booking_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    tour_id INTEGER NOT NULL,
    discount_id INTEGER,
    booking_date DATE NOT NULL DEFAULT CURRENT_DATE,
    participants_count INTEGER NOT NULL DEFAULT 1,
    total_amount NUMERIC(12,2) NOT NULL,
    booking_status VARCHAR(50) NOT NULL DEFAULT 'Бекітілген'
);

CREATE TABLE booking_participants (
    participant_id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    passport_no VARCHAR(40)
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL,
    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    payment_method VARCHAR(50) NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    payment_status VARCHAR(50) NOT NULL DEFAULT 'Төленді'
);

CREATE TABLE insurance (
    insurance_id SERIAL PRIMARY KEY,
    booking_id INTEGER NOT NULL,
    policy_number VARCHAR(60) UNIQUE NOT NULL,
    visa_insurance_approved BOOLEAN NOT NULL DEFAULT FALSE,
    coverage_amount NUMERIC(12,2) NOT NULL,
    insurance_cost NUMERIC(12,2) NOT NULL
);

CREATE TABLE reviews (
    review_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    tour_id INTEGER NOT NULL,
    rating INTEGER NOT NULL,
    comment TEXT,
    review_date DATE DEFAULT CURRENT_DATE
);
