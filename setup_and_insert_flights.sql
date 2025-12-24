-- Step 1: Add missing columns to flights table if they don't exist
-- Run this first to update your table structure

-- Add airline column
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='flights' AND column_name='airline') THEN
        ALTER TABLE flights ADD COLUMN airline VARCHAR(100);
    END IF;
END $$;

-- Add aircraft_type column
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='flights' AND column_name='aircraft_type') THEN
        ALTER TABLE flights ADD COLUMN aircraft_type VARCHAR(100);
    END IF;
END $$;

-- Add departure_time column
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='flights' AND column_name='departure_time') THEN
        ALTER TABLE flights ADD COLUMN departure_time TIME;
    END IF;
END $$;

-- Add arrival_time column
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='flights' AND column_name='arrival_time') THEN
        ALTER TABLE flights ADD COLUMN arrival_time TIME;
    END IF;
END $$;

-- Add duration column
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='flights' AND column_name='duration') THEN
        ALTER TABLE flights ADD COLUMN duration VARCHAR(20);
    END IF;
END $$;

-- Add source_airport column
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='flights' AND column_name='source_airport') THEN
        ALTER TABLE flights ADD COLUMN source_airport VARCHAR(200);
    END IF;
END $$;

-- Add destination_airport column
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='flights' AND column_name='destination_airport') THEN
        ALTER TABLE flights ADD COLUMN destination_airport VARCHAR(200);
    END IF;
END $$;

-- Add flight_class column
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='flights' AND column_name='flight_class') THEN
        ALTER TABLE flights ADD COLUMN flight_class VARCHAR(50);
    END IF;
END $$;

-- Step 2: Insert sample flight data (using only basic columns that definitely exist)
-- This will work even if the new columns don't exist yet

-- Clear existing data (optional - remove if you want to keep existing data)
-- DELETE FROM flights;

-- Insert flights for Delhi to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-101', 'Delhi', 'Mumbai', '2025-12-24', 3500.00, 45),
('6E-201', 'Delhi', 'Mumbai', '2025-12-24', 3200.00, 60),
('SG-301', 'Delhi', 'Mumbai', '2025-12-24', 3800.00, 30),
('AI-102', 'Delhi', 'Mumbai', '2025-12-24', 8500.00, 15);

-- Mumbai to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-103', 'Mumbai', 'Delhi', '2025-12-24', 3600.00, 50),
('6E-202', 'Mumbai', 'Delhi', '2025-12-24', 3300.00, 55);

-- Delhi to Bangalore
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-201', 'Delhi', 'Bangalore', '2025-12-24', 4200.00, 40),
('6E-301', 'Delhi', 'Bangalore', '2025-12-24', 4000.00, 65),
('SG-401', 'Delhi', 'Bangalore', '2025-12-24', 4100.00, 35);

-- Bangalore to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-202', 'Bangalore', 'Delhi', '2025-12-24', 4300.00, 42),
('6E-302', 'Bangalore', 'Delhi', '2025-12-24', 4050.00, 58);

-- Delhi to Chennai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-301', 'Delhi', 'Chennai', '2025-12-24', 4500.00, 38),
('6E-401', 'Delhi', 'Chennai', '2025-12-24', 4300.00, 62),
('SG-501', 'Delhi', 'Chennai', '2025-12-24', 4400.00, 28);

-- Chennai to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-302', 'Chennai', 'Delhi', '2025-12-24', 4600.00, 40),
('6E-402', 'Chennai', 'Delhi', '2025-12-24', 4350.00, 56);

-- Mumbai to Bangalore
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-401', 'Mumbai', 'Bangalore', '2025-12-24', 2800.00, 48),
('6E-501', 'Mumbai', 'Bangalore', '2025-12-24', 2600.00, 70),
('SG-601', 'Mumbai', 'Bangalore', '2025-12-24', 2700.00, 32);

-- Bangalore to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-402', 'Bangalore', 'Mumbai', '2025-12-24', 2850.00, 45),
('6E-502', 'Bangalore', 'Mumbai', '2025-12-24', 2650.00, 68);

-- Mumbai to Chennai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-501', 'Mumbai', 'Chennai', '2025-12-24', 3100.00, 43),
('6E-601', 'Mumbai', 'Chennai', '2025-12-24', 2900.00, 64);

-- Chennai to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-502', 'Chennai', 'Mumbai', '2025-12-24', 3150.00, 41),
('6E-602', 'Chennai', 'Mumbai', '2025-12-24', 2950.00, 66);

-- Delhi to Kolkata
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-601', 'Delhi', 'Kolkata', '2025-12-24', 3800.00, 46),
('6E-701', 'Delhi', 'Kolkata', '2025-12-24', 3600.00, 61);

-- Kolkata to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-602', 'Kolkata', 'Delhi', '2025-12-24', 3900.00, 44),
('6E-702', 'Kolkata', 'Delhi', '2025-12-24', 3650.00, 59);

-- Delhi to Hyderabad
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-701', 'Delhi', 'Hyderabad', '2025-12-24', 4000.00, 47),
('6E-801', 'Delhi', 'Hyderabad', '2025-12-24', 3800.00, 63);

-- Hyderabad to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-702', 'Hyderabad', 'Delhi', '2025-12-24', 4100.00, 39),
('6E-802', 'Hyderabad', 'Delhi', '2025-12-24', 3850.00, 57);

-- Mumbai to Kolkata
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-801', 'Mumbai', 'Kolkata', '2025-12-24', 4200.00, 36),
('6E-901', 'Mumbai', 'Kolkata', '2025-12-24', 4000.00, 54);

-- Kolkata to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-802', 'Kolkata', 'Mumbai', '2025-12-24', 4300.00, 33),
('6E-902', 'Kolkata', 'Mumbai', '2025-12-24', 4050.00, 52);

-- Bangalore to Chennai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-901', 'Bangalore', 'Chennai', '2025-12-24', 2500.00, 49),
('6E-1001', 'Bangalore', 'Chennai', '2025-12-24', 2300.00, 71);

-- Chennai to Bangalore
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-902', 'Chennai', 'Bangalore', '2025-12-24', 2550.00, 37),
('6E-1002', 'Chennai', 'Bangalore', '2025-12-24', 2350.00, 69);

-- Delhi to Pune
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-1001', 'Delhi', 'Pune', '2025-12-24', 3700.00, 41),
('6E-1101', 'Delhi', 'Pune', '2025-12-24', 3500.00, 67);

-- Pune to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-1002', 'Pune', 'Delhi', '2025-12-24', 3750.00, 38),
('6E-1102', 'Pune', 'Delhi', '2025-12-24', 3550.00, 65);

-- Mumbai to Hyderabad
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-1101', 'Mumbai', 'Hyderabad', '2025-12-24', 2900.00, 44),
('6E-1201', 'Mumbai', 'Hyderabad', '2025-12-24', 2700.00, 72);

-- Hyderabad to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('AI-1102', 'Hyderabad', 'Mumbai', '2025-12-24', 2950.00, 42),
('6E-1202', 'Hyderabad', 'Mumbai', '2025-12-24', 2750.00, 70);

-- Add flights with limited seats
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('SG-701', 'Delhi', 'Mumbai', '2025-12-24', 3400.00, 5),
('SG-702', 'Mumbai', 'Delhi', '2025-12-24', 3500.00, 3);

-- Ahmedabad routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-1301', 'Ahmedabad', 'Delhi', '2025-12-24', 3200.00, 48),
('6E-1302', 'Delhi', 'Ahmedabad', '2025-12-24', 3250.00, 52),
('SG-801', 'Ahmedabad', 'Mumbai', '2025-12-24', 2200.00, 58),
('SG-802', 'Mumbai', 'Ahmedabad', '2025-12-24', 2250.00, 54);

-- Jaipur routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-1401', 'Jaipur', 'Delhi', '2025-12-24', 2800.00, 46),
('6E-1402', 'Delhi', 'Jaipur', '2025-12-24', 2850.00, 50),
('AI-1201', 'Jaipur', 'Mumbai', '2025-12-24', 3100.00, 43),
('AI-1202', 'Mumbai', 'Jaipur', '2025-12-24', 3150.00, 41);

-- Goa routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-1501', 'Goa', 'Mumbai', '2025-12-24', 2400.00, 55),
('6E-1502', 'Mumbai', 'Goa', '2025-12-24', 2450.00, 53),
('SG-901', 'Goa', 'Bangalore', '2025-12-24', 2300.00, 49),
('SG-902', 'Bangalore', 'Goa', '2025-12-24', 2350.00, 47);

-- Kochi routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-1601', 'Kochi', 'Bangalore', '2025-12-24', 2600.00, 51),
('6E-1602', 'Bangalore', 'Kochi', '2025-12-24', 2650.00, 49),
('AI-1301', 'Kochi', 'Mumbai', '2025-12-24', 3500.00, 44),
('AI-1302', 'Mumbai', 'Kochi', '2025-12-24', 3550.00, 42);

-- Lucknow routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-1701', 'Lucknow', 'Delhi', '2025-12-24', 2700.00, 57),
('6E-1702', 'Delhi', 'Lucknow', '2025-12-24', 2750.00, 55);

-- Chandigarh routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-1801', 'Chandigarh', 'Delhi', '2025-12-24', 2500.00, 60),
('6E-1802', 'Delhi', 'Chandigarh', '2025-12-24', 2550.00, 58);

-- Bhopal routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-1901', 'Bhopal', 'Delhi', '2025-12-24', 3000.00, 52),
('6E-1902', 'Delhi', 'Bhopal', '2025-12-24', 3050.00, 50);

-- Indore routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-2001', 'Indore', 'Mumbai', '2025-12-24', 2800.00, 54),
('6E-2002', 'Mumbai', 'Indore', '2025-12-24', 2850.00, 52);

-- Nagpur routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-2101', 'Nagpur', 'Mumbai', '2025-12-24', 2600.00, 56),
('6E-2102', 'Mumbai', 'Nagpur', '2025-12-24', 2650.00, 54);

-- Surat routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available) VALUES
('6E-2201', 'Surat', 'Mumbai', '2025-12-24', 2100.00, 62),
('6E-2202', 'Mumbai', 'Surat', '2025-12-24', 2150.00, 60);

-- Step 3: Update the new columns with data (if columns were added)
-- This will populate the additional details for existing flights

-- First update airline and aircraft_type
UPDATE flights SET 
    airline = CASE 
        WHEN flight_number LIKE 'AI-%' THEN 'Air India'
        WHEN flight_number LIKE '6E-%' THEN 'IndiGo'
        WHEN flight_number LIKE 'SG-%' THEN 'SpiceJet'
        ELSE 'Hex Airlines'
    END,
    aircraft_type = CASE 
        WHEN price > 10000 THEN 'Boeing 777'
        WHEN price > 8000 THEN 'Boeing 787'
        ELSE 'Boeing 737'
    END
WHERE airline IS NULL OR airline = '';

-- Update departure_time
UPDATE flights SET 
    departure_time = CASE 
        WHEN flight_number LIKE '%01' OR flight_number LIKE '%02' THEN '08:00:00'::TIME
        WHEN flight_number LIKE '%03' OR flight_number LIKE '%04' THEN '10:00:00'::TIME
        WHEN flight_number LIKE '%05' OR flight_number LIKE '%06' THEN '12:00:00'::TIME
        WHEN flight_number LIKE '%07' OR flight_number LIKE '%08' THEN '14:00:00'::TIME
        WHEN flight_number LIKE '%09' OR flight_number LIKE '%10' THEN '16:00:00'::TIME
        ELSE '18:00:00'::TIME
    END
WHERE departure_time IS NULL;

-- Update arrival_time based on route and departure_time
UPDATE flights SET 
    arrival_time = (departure_time + 
        CASE 
            WHEN (source = 'Delhi' AND destination = 'Mumbai') OR (source = 'Mumbai' AND destination = 'Delhi') THEN INTERVAL '2 hours 30 minutes'
            WHEN (source = 'Delhi' AND destination = 'Bangalore') OR (source = 'Bangalore' AND destination = 'Delhi') THEN INTERVAL '3 hours'
            WHEN (source = 'Delhi' AND destination = 'Chennai') OR (source = 'Chennai' AND destination = 'Delhi') THEN INTERVAL '3 hours 15 minutes'
            WHEN (source = 'Mumbai' AND destination = 'Bangalore') OR (source = 'Bangalore' AND destination = 'Mumbai') THEN INTERVAL '1 hour 30 minutes'
            WHEN (source = 'Mumbai' AND destination = 'Chennai') OR (source = 'Chennai' AND destination = 'Mumbai') THEN INTERVAL '2 hours'
            WHEN (source = 'Bangalore' AND destination = 'Chennai') OR (source = 'Chennai' AND destination = 'Bangalore') THEN INTERVAL '1 hour'
            ELSE INTERVAL '2 hours'
        END)::TIME
WHERE arrival_time IS NULL;
-- Update duration, airports, and flight_class
UPDATE flights SET 
    duration = CASE 
        WHEN source = 'Delhi' AND destination = 'Mumbai' THEN '2h 30m'
        WHEN source = 'Mumbai' AND destination = 'Delhi' THEN '2h 30m'
        WHEN source = 'Delhi' AND destination = 'Bangalore' THEN '3h 00m'
        WHEN source = 'Bangalore' AND destination = 'Delhi' THEN '3h 00m'
        WHEN source = 'Delhi' AND destination = 'Chennai' THEN '3h 15m'
        WHEN source = 'Chennai' AND destination = 'Delhi' THEN '3h 15m'
        WHEN source = 'Mumbai' AND destination = 'Bangalore' THEN '1h 30m'
        WHEN source = 'Bangalore' AND destination = 'Mumbai' THEN '1h 30m'
        WHEN source = 'Mumbai' AND destination = 'Chennai' THEN '2h 00m'
        WHEN source = 'Chennai' AND destination = 'Mumbai' THEN '2h 00m'
        WHEN source = 'Bangalore' AND destination = 'Chennai' THEN '1h 00m'
        WHEN source = 'Chennai' AND destination = 'Bangalore' THEN '1h 00m'
        ELSE '2h 00m'
    END,
    source_airport = source || ' Airport',
    destination_airport = destination || ' Airport',
    flight_class = 'Economy'
WHERE duration IS NULL OR duration = '';

-- Verify the data
SELECT COUNT(*) as total_flights FROM flights;
SELECT source, destination, COUNT(*) as flight_count FROM flights GROUP BY source, destination ORDER BY source, destination;

