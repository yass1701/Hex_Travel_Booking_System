package com.hex.travel.models;

import java.sql.Date;
import java.sql.Time;

public class Flight {
    private int flightId;
    private String flightNumber;
    private String source;
    private String destination;
    private Date travelDate;
    private Time departureTime;
    private Time arrivalTime;
    private String duration;
    private String airline;
    private String aircraftType;
    private double price;
    private int seatsAvailable;
    private String sourceAirport;
    private String destinationAirport;
    private String flightClass;

    public Flight() {}

    // Original constructor for backward compatibility
    public Flight(int flightId, String flightNumber, String source, String destination, Date travelDate, double price, int seatsAvailable) {
        this.flightId = flightId;
        this.flightNumber = flightNumber;
        this.source = source;
        this.destination = destination;
        this.travelDate = travelDate;
        this.price = price;
        this.seatsAvailable = seatsAvailable;
    }

    // Enhanced constructor with all details
    public Flight(int flightId, String flightNumber, String source, String destination, Date travelDate, 
                  Time departureTime, Time arrivalTime, String duration, String airline, String aircraftType,
                  double price, int seatsAvailable, String sourceAirport, String destinationAirport, String flightClass) {
        this.flightId = flightId;
        this.flightNumber = flightNumber;
        this.source = source;
        this.destination = destination;
        this.travelDate = travelDate;
        this.departureTime = departureTime;
        this.arrivalTime = arrivalTime;
        this.duration = duration;
        this.airline = airline;
        this.aircraftType = aircraftType;
        this.price = price;
        this.seatsAvailable = seatsAvailable;
        this.sourceAirport = sourceAirport;
        this.destinationAirport = destinationAirport;
        this.flightClass = flightClass;
    }

    // Getters
    public int getFlightId() { return flightId; }
    public String getFlightNumber() { return flightNumber; }
    public String getSource() { return source; }
    public String getDestination() { return destination; }
    public Date getTravelDate() { return travelDate; }
    public Time getDepartureTime() { return departureTime; }
    public Time getArrivalTime() { return arrivalTime; }
    public String getDuration() { return duration != null ? duration : "N/A"; }
    public String getAirline() { return airline != null ? airline : "Hex Airlines"; }
    public String getAircraftType() { return aircraftType != null ? aircraftType : "Boeing 737"; }
    public double getPrice() { return price; }
    public int getSeatsAvailable() { return seatsAvailable; }
    public String getSourceAirport() { return sourceAirport != null ? sourceAirport : source + " Airport"; }
    public String getDestinationAirport() { return destinationAirport != null ? destinationAirport : destination + " Airport"; }
    public String getFlightClass() { return flightClass != null ? flightClass : "Economy"; }

    // Setters
    public void setFlightId(int flightId) { this.flightId = flightId; }
    public void setFlightNumber(String flightNumber) { this.flightNumber = flightNumber; }
    public void setSource(String source) { this.source = source; }
    public void setDestination(String destination) { this.destination = destination; }
    public void setTravelDate(Date travelDate) { this.travelDate = travelDate; }
    public void setDepartureTime(Time departureTime) { this.departureTime = departureTime; }
    public void setArrivalTime(Time arrivalTime) { this.arrivalTime = arrivalTime; }
    public void setDuration(String duration) { this.duration = duration; }
    public void setAirline(String airline) { this.airline = airline; }
    public void setAircraftType(String aircraftType) { this.aircraftType = aircraftType; }
    public void setPrice(double price) { this.price = price; }
    public void setSeatsAvailable(int seatsAvailable) { this.seatsAvailable = seatsAvailable; }
    public void setSourceAirport(String sourceAirport) { this.sourceAirport = sourceAirport; }
    public void setDestinationAirport(String destinationAirport) { this.destinationAirport = destinationAirport; }
    public void setFlightClass(String flightClass) { this.flightClass = flightClass; }

    // String representation for printing
    @Override
    public String toString() {
        return "Flight [" + flightNumber + " | " + source + " -> " + destination + " | Price: $" + price + "]";
    }
}