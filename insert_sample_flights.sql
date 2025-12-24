-- Sample Flight Data for Hex Travel Booking System
-- Run this script in your PostgreSQL database to insert sample flights

-- Insert flights for various routes
-- Delhi to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-101', 'Delhi', 'Mumbai', '2025-12-24', 3500.00, 45, 'Air India', 'Boeing 737', '08:00:00', '10:30:00', '2h 30m', 'Indira Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-201', 'Delhi', 'Mumbai', '2025-12-24', 3200.00, 60, 'IndiGo', 'Airbus A320', '10:15:00', '12:45:00', '2h 30m', 'Indira Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('SG-301', 'Delhi', 'Mumbai', '2025-12-24', 3800.00, 30, 'SpiceJet', 'Boeing 737', '14:30:00', '17:00:00', '2h 30m', 'Indira Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('AI-102', 'Delhi', 'Mumbai', '2025-12-24', 8500.00, 15, 'Air India', 'Boeing 777', '18:00:00', '20:30:00', '2h 30m', 'Indira Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Business');

-- Mumbai to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-103', 'Mumbai', 'Delhi', '2025-12-24', 3600.00, 50, 'Air India', 'Boeing 737', '07:30:00', '10:00:00', '2h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-202', 'Mumbai', 'Delhi', '2025-12-24', 3300.00, 55, 'IndiGo', 'Airbus A320', '11:00:00', '13:30:00', '2h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Indira Gandhi International Airport', 'Economy');

-- Delhi to Bangalore
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-201', 'Delhi', 'Bangalore', '2025-12-24', 4200.00, 40, 'Air India', 'Boeing 737', '06:00:00', '09:00:00', '3h 00m', 'Indira Gandhi International Airport', 'Kempegowda International Airport', 'Economy'),
('6E-301', 'Delhi', 'Bangalore', '2025-12-24', 4000.00, 65, 'IndiGo', 'Airbus A320', '09:30:00', '12:30:00', '3h 00m', 'Indira Gandhi International Airport', 'Kempegowda International Airport', 'Economy'),
('SG-401', 'Delhi', 'Bangalore', '2025-12-24', 4100.00, 35, 'SpiceJet', 'Boeing 737', '15:00:00', '18:00:00', '3h 00m', 'Indira Gandhi International Airport', 'Kempegowda International Airport', 'Economy');

-- Bangalore to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-202', 'Bangalore', 'Delhi', '2025-12-24', 4300.00, 42, 'Air India', 'Boeing 737', '10:00:00', '13:00:00', '3h 00m', 'Kempegowda International Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-302', 'Bangalore', 'Delhi', '2025-12-24', 4050.00, 58, 'IndiGo', 'Airbus A320', '16:30:00', '19:30:00', '3h 00m', 'Kempegowda International Airport', 'Indira Gandhi International Airport', 'Economy');

-- Delhi to Chennai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-301', 'Delhi', 'Chennai', '2025-12-24', 4500.00, 38, 'Air India', 'Boeing 737', '07:00:00', '10:15:00', '3h 15m', 'Indira Gandhi International Airport', 'Chennai International Airport', 'Economy'),
('6E-401', 'Delhi', 'Chennai', '2025-12-24', 4300.00, 62, 'IndiGo', 'Airbus A320', '12:00:00', '15:15:00', '3h 15m', 'Indira Gandhi International Airport', 'Chennai International Airport', 'Economy'),
('SG-501', 'Delhi', 'Chennai', '2025-12-24', 4400.00, 28, 'SpiceJet', 'Boeing 737', '17:30:00', '20:45:00', '3h 15m', 'Indira Gandhi International Airport', 'Chennai International Airport', 'Economy');

-- Chennai to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-302', 'Chennai', 'Delhi', '2025-12-24', 4600.00, 40, 'Air India', 'Boeing 737', '08:30:00', '11:45:00', '3h 15m', 'Chennai International Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-402', 'Chennai', 'Delhi', '2025-12-24', 4350.00, 56, 'IndiGo', 'Airbus A320', '14:00:00', '17:15:00', '3h 15m', 'Chennai International Airport', 'Indira Gandhi International Airport', 'Economy');

-- Mumbai to Bangalore
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-401', 'Mumbai', 'Bangalore', '2025-12-24', 2800.00, 48, 'Air India', 'Boeing 737', '08:00:00', '09:30:00', '1h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Kempegowda International Airport', 'Economy'),
('6E-501', 'Mumbai', 'Bangalore', '2025-12-24', 2600.00, 70, 'IndiGo', 'Airbus A320', '11:30:00', '13:00:00', '1h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Kempegowda International Airport', 'Economy'),
('SG-601', 'Mumbai', 'Bangalore', '2025-12-24', 2700.00, 32, 'SpiceJet', 'Boeing 737', '19:00:00', '20:30:00', '1h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Kempegowda International Airport', 'Economy');

-- Bangalore to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-402', 'Bangalore', 'Mumbai', '2025-12-24', 2850.00, 45, 'Air India', 'Boeing 737', '10:00:00', '11:30:00', '1h 30m', 'Kempegowda International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-502', 'Bangalore', 'Mumbai', '2025-12-24', 2650.00, 68, 'IndiGo', 'Airbus A320', '15:30:00', '17:00:00', '1h 30m', 'Kempegowda International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy');

-- Mumbai to Chennai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-501', 'Mumbai', 'Chennai', '2025-12-24', 3100.00, 43, 'Air India', 'Boeing 737', '09:00:00', '11:00:00', '2h 00m', 'Chhatrapati Shivaji Maharaj International Airport', 'Chennai International Airport', 'Economy'),
('6E-601', 'Mumbai', 'Chennai', '2025-12-24', 2900.00, 64, 'IndiGo', 'Airbus A320', '13:00:00', '15:00:00', '2h 00m', 'Chhatrapati Shivaji Maharaj International Airport', 'Chennai International Airport', 'Economy');

-- Chennai to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-502', 'Chennai', 'Mumbai', '2025-12-24', 3150.00, 41, 'Air India', 'Boeing 737', '07:30:00', '09:30:00', '2h 00m', 'Chennai International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-602', 'Chennai', 'Mumbai', '2025-12-24', 2950.00, 66, 'IndiGo', 'Airbus A320', '16:00:00', '18:00:00', '2h 00m', 'Chennai International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy');

-- Delhi to Kolkata
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-601', 'Delhi', 'Kolkata', '2025-12-24', 3800.00, 46, 'Air India', 'Boeing 737', '06:30:00', '09:00:00', '2h 30m', 'Indira Gandhi International Airport', 'Netaji Subhas Chandra Bose International Airport', 'Economy'),
('6E-701', 'Delhi', 'Kolkata', '2025-12-24', 3600.00, 61, 'IndiGo', 'Airbus A320', '14:00:00', '16:30:00', '2h 30m', 'Indira Gandhi International Airport', 'Netaji Subhas Chandra Bose International Airport', 'Economy');

-- Kolkata to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-602', 'Kolkata', 'Delhi', '2025-12-24', 3900.00, 44, 'Air India', 'Boeing 737', '10:30:00', '13:00:00', '2h 30m', 'Netaji Subhas Chandra Bose International Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-702', 'Kolkata', 'Delhi', '2025-12-24', 3650.00, 59, 'IndiGo', 'Airbus A320', '18:00:00', '20:30:00', '2h 30m', 'Netaji Subhas Chandra Bose International Airport', 'Indira Gandhi International Airport', 'Economy');

-- Delhi to Hyderabad
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-701', 'Delhi', 'Hyderabad', '2025-12-24', 4000.00, 47, 'Air India', 'Boeing 737', '08:30:00', '11:00:00', '2h 30m', 'Indira Gandhi International Airport', 'Rajiv Gandhi International Airport', 'Economy'),
('6E-801', 'Delhi', 'Hyderabad', '2025-12-24', 3800.00, 63, 'IndiGo', 'Airbus A320', '15:30:00', '18:00:00', '2h 30m', 'Indira Gandhi International Airport', 'Rajiv Gandhi International Airport', 'Economy');

-- Hyderabad to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-702', 'Hyderabad', 'Delhi', '2025-12-24', 4100.00, 39, 'Air India', 'Boeing 737', '09:00:00', '11:30:00', '2h 30m', 'Rajiv Gandhi International Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-802', 'Hyderabad', 'Delhi', '2025-12-24', 3850.00, 57, 'IndiGo', 'Airbus A320', '17:00:00', '19:30:00', '2h 30m', 'Rajiv Gandhi International Airport', 'Indira Gandhi International Airport', 'Economy');

-- Mumbai to Kolkata
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-801', 'Mumbai', 'Kolkata', '2025-12-24', 4200.00, 36, 'Air India', 'Boeing 737', '07:00:00', '10:00:00', '3h 00m', 'Chhatrapati Shivaji Maharaj International Airport', 'Netaji Subhas Chandra Bose International Airport', 'Economy'),
('6E-901', 'Mumbai', 'Kolkata', '2025-12-24', 4000.00, 54, 'IndiGo', 'Airbus A320', '12:30:00', '15:30:00', '3h 00m', 'Chhatrapati Shivaji Maharaj International Airport', 'Netaji Subhas Chandra Bose International Airport', 'Economy');

-- Kolkata to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-802', 'Kolkata', 'Mumbai', '2025-12-24', 4300.00, 33, 'Air India', 'Boeing 737', '11:00:00', '14:00:00', '3h 00m', 'Netaji Subhas Chandra Bose International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-902', 'Kolkata', 'Mumbai', '2025-12-24', 4050.00, 52, 'IndiGo', 'Airbus A320', '19:30:00', '22:30:00', '3h 00m', 'Netaji Subhas Chandra Bose International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy');

-- Bangalore to Chennai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-901', 'Bangalore', 'Chennai', '2025-12-24', 2500.00, 49, 'Air India', 'Boeing 737', '08:00:00', '09:00:00', '1h 00m', 'Kempegowda International Airport', 'Chennai International Airport', 'Economy'),
('6E-1001', 'Bangalore', 'Chennai', '2025-12-24', 2300.00, 71, 'IndiGo', 'Airbus A320', '13:00:00', '14:00:00', '1h 00m', 'Kempegowda International Airport', 'Chennai International Airport', 'Economy');

-- Chennai to Bangalore
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-902', 'Chennai', 'Bangalore', '2025-12-24', 2550.00, 37, 'Air India', 'Boeing 737', '10:00:00', '11:00:00', '1h 00m', 'Chennai International Airport', 'Kempegowda International Airport', 'Economy'),
('6E-1002', 'Chennai', 'Bangalore', '2025-12-24', 2350.00, 69, 'IndiGo', 'Airbus A320', '17:00:00', '18:00:00', '1h 00m', 'Chennai International Airport', 'Kempegowda International Airport', 'Economy');

-- Delhi to Pune
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-1001', 'Delhi', 'Pune', '2025-12-24', 3700.00, 41, 'Air India', 'Boeing 737', '09:00:00', '11:15:00', '2h 15m', 'Indira Gandhi International Airport', 'Pune Airport', 'Economy'),
('6E-1101', 'Delhi', 'Pune', '2025-12-24', 3500.00, 67, 'IndiGo', 'Airbus A320', '16:00:00', '18:15:00', '2h 15m', 'Indira Gandhi International Airport', 'Pune Airport', 'Economy');

-- Pune to Delhi
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-1002', 'Pune', 'Delhi', '2025-12-24', 3750.00, 38, 'Air India', 'Boeing 737', '12:00:00', '14:15:00', '2h 15m', 'Pune Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-1102', 'Pune', 'Delhi', '2025-12-24', 3550.00, 65, 'IndiGo', 'Airbus A320', '19:30:00', '21:45:00', '2h 15m', 'Pune Airport', 'Indira Gandhi International Airport', 'Economy');

-- Mumbai to Hyderabad
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-1101', 'Mumbai', 'Hyderabad', '2025-12-24', 2900.00, 44, 'Air India', 'Boeing 737', '10:00:00', '11:30:00', '1h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Rajiv Gandhi International Airport', 'Economy'),
('6E-1201', 'Mumbai', 'Hyderabad', '2025-12-24', 2700.00, 72, 'IndiGo', 'Airbus A320', '14:30:00', '16:00:00', '1h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Rajiv Gandhi International Airport', 'Economy');

-- Hyderabad to Mumbai
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-1102', 'Hyderabad', 'Mumbai', '2025-12-24', 2950.00, 42, 'Air India', 'Boeing 737', '08:30:00', '10:00:00', '1h 30m', 'Rajiv Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-1202', 'Hyderabad', 'Mumbai', '2025-12-24', 2750.00, 70, 'IndiGo', 'Airbus A320', '18:00:00', '19:30:00', '1h 30m', 'Rajiv Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy');

-- Add some Business and First Class flights
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('AI-1501', 'Delhi', 'Mumbai', '2025-12-24', 12000.00, 8, 'Air India', 'Boeing 777', '08:00:00', '10:30:00', '2h 30m', 'Indira Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Business'),
('AI-1502', 'Mumbai', 'Delhi', '2025-12-24', 12500.00, 6, 'Air India', 'Boeing 777', '18:00:00', '20:30:00', '2h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Indira Gandhi International Airport', 'Business'),
('AI-2001', 'Delhi', 'Bangalore', '2025-12-24', 15000.00, 4, 'Air India', 'Boeing 787', '09:00:00', '12:00:00', '3h 00m', 'Indira Gandhi International Airport', 'Kempegowda International Airport', 'First Class'),
('6E-2001', 'Delhi', 'Mumbai', '2025-12-24', 11000.00, 10, 'IndiGo', 'Airbus A321', '10:00:00', '12:30:00', '2h 30m', 'Indira Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Business');

-- Add some flights with limited seats
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('SG-701', 'Delhi', 'Mumbai', '2025-12-24', 3400.00, 5, 'SpiceJet', 'Boeing 737', '20:00:00', '22:30:00', '2h 30m', 'Indira Gandhi International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('SG-702', 'Mumbai', 'Delhi', '2025-12-24', 3500.00, 3, 'SpiceJet', 'Boeing 737', '06:00:00', '08:30:00', '2h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Indira Gandhi International Airport', 'Economy');

-- Add flights for Ahmedabad routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-1301', 'Ahmedabad', 'Delhi', '2025-12-24', 3200.00, 48, 'IndiGo', 'Airbus A320', '08:00:00', '09:30:00', '1h 30m', 'Sardar Vallabhbhai Patel International Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-1302', 'Delhi', 'Ahmedabad', '2025-12-24', 3250.00, 52, 'IndiGo', 'Airbus A320', '15:00:00', '16:30:00', '1h 30m', 'Indira Gandhi International Airport', 'Sardar Vallabhbhai Patel International Airport', 'Economy'),
('SG-801', 'Ahmedabad', 'Mumbai', '2025-12-24', 2200.00, 58, 'SpiceJet', 'Boeing 737', '10:00:00', '11:00:00', '1h 00m', 'Sardar Vallabhbhai Patel International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('SG-802', 'Mumbai', 'Ahmedabad', '2025-12-24', 2250.00, 54, 'SpiceJet', 'Boeing 737', '17:00:00', '18:00:00', '1h 00m', 'Chhatrapati Shivaji Maharaj International Airport', 'Sardar Vallabhbhai Patel International Airport', 'Economy');

-- Add flights for Jaipur routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-1401', 'Jaipur', 'Delhi', '2025-12-24', 2800.00, 46, 'IndiGo', 'Airbus A320', '09:00:00', '10:00:00', '1h 00m', 'Jaipur International Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-1402', 'Delhi', 'Jaipur', '2025-12-24', 2850.00, 50, 'IndiGo', 'Airbus A320', '11:00:00', '12:00:00', '1h 00m', 'Indira Gandhi International Airport', 'Jaipur International Airport', 'Economy'),
('AI-1201', 'Jaipur', 'Mumbai', '2025-12-24', 3100.00, 43, 'Air India', 'Boeing 737', '13:00:00', '14:30:00', '1h 30m', 'Jaipur International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('AI-1202', 'Mumbai', 'Jaipur', '2025-12-24', 3150.00, 41, 'Air India', 'Boeing 737', '16:00:00', '17:30:00', '1h 30m', 'Chhatrapati Shivaji Maharaj International Airport', 'Jaipur International Airport', 'Economy');

-- Add flights for Goa routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-1501', 'Goa', 'Mumbai', '2025-12-24', 2400.00, 55, 'IndiGo', 'Airbus A320', '08:30:00', '09:30:00', '1h 00m', 'Goa International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-1502', 'Mumbai', 'Goa', '2025-12-24', 2450.00, 53, 'IndiGo', 'Airbus A320', '10:30:00', '11:30:00', '1h 00m', 'Chhatrapati Shivaji Maharaj International Airport', 'Goa International Airport', 'Economy'),
('SG-901', 'Goa', 'Bangalore', '2025-12-24', 2300.00, 49, 'SpiceJet', 'Boeing 737', '14:00:00', '15:00:00', '1h 00m', 'Goa International Airport', 'Kempegowda International Airport', 'Economy'),
('SG-902', 'Bangalore', 'Goa', '2025-12-24', 2350.00, 47, 'SpiceJet', 'Boeing 737', '18:00:00', '19:00:00', '1h 00m', 'Kempegowda International Airport', 'Goa International Airport', 'Economy');

-- Add flights for Kochi routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-1601', 'Kochi', 'Bangalore', '2025-12-24', 2600.00, 51, 'IndiGo', 'Airbus A320', '07:00:00', '08:00:00', '1h 00m', 'Cochin International Airport', 'Kempegowda International Airport', 'Economy'),
('6E-1602', 'Bangalore', 'Kochi', '2025-12-24', 2650.00, 49, 'IndiGo', 'Airbus A320', '12:00:00', '13:00:00', '1h 00m', 'Kempegowda International Airport', 'Cochin International Airport', 'Economy'),
('AI-1301', 'Kochi', 'Mumbai', '2025-12-24', 3500.00, 44, 'Air India', 'Boeing 737', '09:30:00', '11:30:00', '2h 00m', 'Cochin International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('AI-1302', 'Mumbai', 'Kochi', '2025-12-24', 3550.00, 42, 'Air India', 'Boeing 737', '15:00:00', '17:00:00', '2h 00m', 'Chhatrapati Shivaji Maharaj International Airport', 'Cochin International Airport', 'Economy');

-- Add flights for Lucknow routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-1701', 'Lucknow', 'Delhi', '2025-12-24', 2700.00, 57, 'IndiGo', 'Airbus A320', '08:00:00', '09:00:00', '1h 00m', 'Chaudhary Charan Singh International Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-1702', 'Delhi', 'Lucknow', '2025-12-24', 2750.00, 55, 'IndiGo', 'Airbus A320', '14:00:00', '15:00:00', '1h 00m', 'Indira Gandhi International Airport', 'Chaudhary Charan Singh International Airport', 'Economy');

-- Add flights for Chandigarh routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-1801', 'Chandigarh', 'Delhi', '2025-12-24', 2500.00, 60, 'IndiGo', 'Airbus A320', '09:00:00', '09:45:00', '0h 45m', 'Chandigarh Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-1802', 'Delhi', 'Chandigarh', '2025-12-24', 2550.00, 58, 'IndiGo', 'Airbus A320', '16:00:00', '16:45:00', '0h 45m', 'Indira Gandhi International Airport', 'Chandigarh Airport', 'Economy');

-- Add flights for Bhopal routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-1901', 'Bhopal', 'Delhi', '2025-12-24', 3000.00, 52, 'IndiGo', 'Airbus A320', '10:00:00', '11:30:00', '1h 30m', 'Raja Bhoj Airport', 'Indira Gandhi International Airport', 'Economy'),
('6E-1902', 'Delhi', 'Bhopal', '2025-12-24', 3050.00, 50, 'IndiGo', 'Airbus A320', '17:00:00', '18:30:00', '1h 30m', 'Indira Gandhi International Airport', 'Raja Bhoj Airport', 'Economy');

-- Add flights for Indore routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-2001', 'Indore', 'Mumbai', '2025-12-24', 2800.00, 54, 'IndiGo', 'Airbus A320', '11:00:00', '12:00:00', '1h 00m', 'Devi Ahilya Bai Holkar Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-2002', 'Mumbai', 'Indore', '2025-12-24', 2850.00, 52, 'IndiGo', 'Airbus A320', '13:00:00', '14:00:00', '1h 00m', 'Chhatrapati Shivaji Maharaj International Airport', 'Devi Ahilya Bai Holkar Airport', 'Economy');

-- Add flights for Nagpur routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-2101', 'Nagpur', 'Mumbai', '2025-12-24', 2600.00, 56, 'IndiGo', 'Airbus A320', '12:00:00', '13:15:00', '1h 15m', 'Dr. Babasaheb Ambedkar International Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-2102', 'Mumbai', 'Nagpur', '2025-12-24', 2650.00, 54, 'IndiGo', 'Airbus A320', '15:00:00', '16:15:00', '1h 15m', 'Chhatrapati Shivaji Maharaj International Airport', 'Dr. Babasaheb Ambedkar International Airport', 'Economy');

-- Add flights for Surat routes
INSERT INTO flights (flight_number, source, destination, travel_date, price, seats_available, airline, aircraft_type, departure_time, arrival_time, duration, source_airport, destination_airport, flight_class) VALUES
('6E-2201', 'Surat', 'Mumbai', '2025-12-24', 2100.00, 62, 'IndiGo', 'Airbus A320', '08:00:00', '08:45:00', '0h 45m', 'Surat Airport', 'Chhatrapati Shivaji Maharaj International Airport', 'Economy'),
('6E-2202', 'Mumbai', 'Surat', '2025-12-24', 2150.00, 60, 'IndiGo', 'Airbus A320', '19:00:00', '19:45:00', '0h 45m', 'Chhatrapati Shivaji Maharaj International Airport', 'Surat Airport', 'Economy');

-- Verify the data
SELECT COUNT(*) as total_flights FROM flights;
SELECT source, destination, COUNT(*) as flight_count FROM flights GROUP BY source, destination ORDER BY source, destination;

