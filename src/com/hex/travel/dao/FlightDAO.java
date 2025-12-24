package com.hex.travel.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;
import com.hex.travel.config.DBConnection;
import com.hex.travel.models.Flight;

public class FlightDAO {

    public List<Flight> searchFlights(String source, String destination) {
        List<Flight> flightList = new ArrayList<>();
        
        // UPGRADE: Use LOWER() to ignore capital/small letter differences
        String sql = "SELECT * FROM flights WHERE LOWER(source) = LOWER(?) AND LOWER(destination) = LOWER(?) AND seats_available > 0";

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, source);
            pstmt.setString(2, destination);

            ResultSet rs = pstmt.executeQuery();
            ResultSetMetaData metaData = rs.getMetaData();
            int columnCount = metaData.getColumnCount();

            // Check which columns exist
            boolean hasDepartureTime = hasColumn(metaData, "departure_time");
            boolean hasArrivalTime = hasColumn(metaData, "arrival_time");
            boolean hasDuration = hasColumn(metaData, "duration");
            boolean hasAirline = hasColumn(metaData, "airline");
            boolean hasAircraftType = hasColumn(metaData, "aircraft_type");
            boolean hasSourceAirport = hasColumn(metaData, "source_airport");
            boolean hasDestinationAirport = hasColumn(metaData, "destination_airport");
            boolean hasFlightClass = hasColumn(metaData, "flight_class");

            while (rs.next()) {
                Flight flight = new Flight(
                    rs.getInt("flight_id"),
                    rs.getString("flight_number"),
                    rs.getString("source"),
                    rs.getString("destination"),
                    rs.getDate("travel_date"),
                    rs.getDouble("price"),
                    rs.getInt("seats_available")
                );

                // Set additional fields if they exist in the database
                if (hasDepartureTime) {
                    Time depTime = rs.getTime("departure_time");
                    if (rs.wasNull()) depTime = null;
                    flight.setDepartureTime(depTime);
                }
                
                if (hasArrivalTime) {
                    Time arrTime = rs.getTime("arrival_time");
                    if (rs.wasNull()) arrTime = null;
                    flight.setArrivalTime(arrTime);
                }
                
                if (hasDuration) {
                    String duration = rs.getString("duration");
                    flight.setDuration(duration);
                }
                
                if (hasAirline) {
                    String airline = rs.getString("airline");
                    flight.setAirline(airline);
                }
                
                if (hasAircraftType) {
                    String aircraft = rs.getString("aircraft_type");
                    flight.setAircraftType(aircraft);
                }
                
                if (hasSourceAirport) {
                    String srcAirport = rs.getString("source_airport");
                    flight.setSourceAirport(srcAirport);
                }
                
                if (hasDestinationAirport) {
                    String destAirport = rs.getString("destination_airport");
                    flight.setDestinationAirport(destAirport);
                }
                
                if (hasFlightClass) {
                    String flightClass = rs.getString("flight_class");
                    flight.setFlightClass(flightClass);
                }

                flightList.add(flight);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return flightList;
    }

    // Helper method to check if a column exists in the result set
    private boolean hasColumn(ResultSetMetaData metaData, String columnName) {
        try {
            int columnCount = metaData.getColumnCount();
            for (int i = 1; i <= columnCount; i++) {
                if (metaData.getColumnName(i).equalsIgnoreCase(columnName)) {
                    return true;
                }
            }
        } catch (Exception e) {
            return false;
        }
        return false;
    }
}