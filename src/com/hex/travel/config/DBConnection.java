package com.hex.travel.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    
    // Database credentials
    private static final String URL = "jdbc:postgresql://localhost:5432/hex_travel_booking";
    private static final String USERNAME = "postgres"; 
    private static final String PASSWORD = "your_password_here"; // <--- CHANGE THIS TO YOUR PASSWORD

    public static Connection getConnection() {
        Connection connection = null;
        try {
            // Load the PostgreSQL Driver
            Class.forName("org.postgresql.Driver");
            
            // Create Connection
            connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            System.out.println("Connection Successful!"); 
            
        } catch (ClassNotFoundException e) {
            System.out.println("PostgreSQL JDBC Driver not found. Did you add the JAR?");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Connection Failed! Check URL, User, or Password.");
            e.printStackTrace();
        }
        return connection;
    }
    
    // Main method to test the connection immediately
    public static void main(String[] args) {
        getConnection();
    }
}