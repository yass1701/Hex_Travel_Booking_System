package com.hex.travel.main;

import javax.swing.*;
import javax.swing.border.EmptyBorder;
import javax.swing.border.TitledBorder;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.DefaultTableCellRenderer;
import javax.swing.table.TableRowSorter;
import javax.swing.RowSorter;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.awt.event.MouseAdapter;
import java.awt.event.MouseEvent;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.Date;
import java.util.ArrayList;
import com.hex.travel.dao.FlightDAO;
import com.hex.travel.models.Flight;

public class MainApp extends JFrame {

    // UI Components
    private JComboBox<String> sourceField, destField;
    private JTextField dateField;
    private JComboBox<String> classComboBox, sortComboBox;
    private JSpinner minPriceSpinner, maxPriceSpinner;
    private JTable resultTable;
    private DefaultTableModel tableModel;
    private FlightDAO flightDAO;
    private JTextArea detailsArea;
    private JLabel statusLabel;
    private List<Flight> currentFlights;
    private List<Flight> filteredFlights; // Store filtered flights for table display

    // Color Scheme
    private final Color PRIMARY_COLOR = new Color(25, 118, 210); // Material Blue
    private final Color SECONDARY_COLOR = new Color(33, 150, 243);
    private final Color ACCENT_COLOR = new Color(76, 175, 80); // Green
    private final Color BACKGROUND_COLOR = new Color(245, 247, 250);
    private final Color CARD_COLOR = Color.WHITE;

    public MainApp() {
        flightDAO = new FlightDAO();
        currentFlights = new java.util.ArrayList<>();
        filteredFlights = new java.util.ArrayList<>();

        // Window Setup
        setTitle("✈️ Hex Travel Booking System - Premium Edition");
        setSize(1400, 850);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLocationRelativeTo(null);
        setLayout(new BorderLayout(10, 10));
        getContentPane().setBackground(BACKGROUND_COLOR);

        // Create main panels
        createHeaderPanel();
        createSearchPanel();
        createResultsPanel();
        createDetailsPanel();
        createStatusBar();

        // Make Visible
        setVisible(true);
    }

    private void createHeaderPanel() {
        JPanel headerPanel = new JPanel();
        headerPanel.setBackground(PRIMARY_COLOR);
        headerPanel.setLayout(new BorderLayout());
        headerPanel.setBorder(new EmptyBorder(20, 30, 20, 30));

        JLabel titleLabel = new JLabel("✈️ HEX TRAVEL BOOKING SYSTEM");
        titleLabel.setForeground(Color.WHITE);
        titleLabel.setFont(new Font("Segoe UI", Font.BOLD, 28));
        
        JLabel subtitleLabel = new JLabel("Your Journey, Our Priority");
        subtitleLabel.setForeground(new Color(200, 230, 255));
        subtitleLabel.setFont(new Font("Segoe UI", Font.PLAIN, 14));

        JPanel titlePanel = new JPanel(new BorderLayout());
        titlePanel.setBackground(PRIMARY_COLOR);
        titlePanel.add(titleLabel, BorderLayout.NORTH);
        titlePanel.add(subtitleLabel, BorderLayout.SOUTH);

        headerPanel.add(titlePanel, BorderLayout.WEST);

        // User info panel (placeholder)
        JPanel userPanel = new JPanel(new FlowLayout(FlowLayout.RIGHT));
        userPanel.setBackground(PRIMARY_COLOR);
        JLabel userLabel = new JLabel("👤 Guest User");
        userLabel.setForeground(Color.WHITE);
        userLabel.setFont(new Font("Segoe UI", Font.PLAIN, 14));
        userPanel.add(userLabel);
        headerPanel.add(userPanel, BorderLayout.EAST);

        add(headerPanel, BorderLayout.NORTH);
    }

    private void createSearchPanel() {
        JPanel searchPanel = new JPanel();
        searchPanel.setBackground(CARD_COLOR);
        searchPanel.setBorder(new TitledBorder(
            new EmptyBorder(15, 15, 15, 15),
            "🔍 Search & Filter Flights",
            TitledBorder.LEFT,
            TitledBorder.TOP,
            new Font("Segoe UI", Font.BOLD, 16),
            PRIMARY_COLOR
        ));
        searchPanel.setLayout(new GridBagLayout());
        GridBagConstraints gbc = new GridBagConstraints();
        gbc.insets = new Insets(8, 8, 8, 8);
        gbc.anchor = GridBagConstraints.WEST;

        // Row 1: Source and Destination
        gbc.gridx = 0; gbc.gridy = 0;
        searchPanel.add(new JLabel("📍 From:"), gbc);
        gbc.gridx = 1;
        String[] cities = {"Select City", "Delhi", "Mumbai", "Bangalore", "Chennai", "Kolkata", 
                          "Hyderabad", "Pune", "Ahmedabad", "Jaipur", "Goa", "Kochi", 
                          "Lucknow", "Chandigarh", "Bhopal", "Indore", "Nagpur", "Surat"};
        sourceField = new JComboBox<>(cities);
        sourceField.setFont(new Font("Segoe UI", Font.PLAIN, 14));
        sourceField.setToolTipText("Select departure city");
        sourceField.setPreferredSize(new Dimension(180, 30));
        searchPanel.add(sourceField, gbc);

        gbc.gridx = 2;
        searchPanel.add(new JLabel("📍 To:"), gbc);
        gbc.gridx = 3;
        destField = new JComboBox<>(cities);
        destField.setFont(new Font("Segoe UI", Font.PLAIN, 14));
        destField.setToolTipText("Select destination city");
        destField.setPreferredSize(new Dimension(180, 30));
        searchPanel.add(destField, gbc);

        // Row 2: Date and Class
        gbc.gridx = 0; gbc.gridy = 1;
        searchPanel.add(new JLabel("📅 Travel Date:"), gbc);
        gbc.gridx = 1;
        dateField = new JTextField(15);
        dateField.setFont(new Font("Segoe UI", Font.PLAIN, 14));
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        dateField.setText(sdf.format(new Date()));
        dateField.setToolTipText("Format: YYYY-MM-DD");
        searchPanel.add(dateField, gbc);

        gbc.gridx = 2;
        searchPanel.add(new JLabel("💺 Class:"), gbc);
        gbc.gridx = 3;
        classComboBox = new JComboBox<>(new String[]{"All", "Economy", "Business", "First Class"});
        classComboBox.setFont(new Font("Segoe UI", Font.PLAIN, 14));
        searchPanel.add(classComboBox, gbc);

        // Row 3: Price Range
        gbc.gridx = 0; gbc.gridy = 2;
        searchPanel.add(new JLabel("💰 Price Range:"), gbc);
        gbc.gridx = 1;
        minPriceSpinner = new JSpinner(new SpinnerNumberModel(0, 0, 10000, 50));
        minPriceSpinner.setFont(new Font("Segoe UI", Font.PLAIN, 14));
        searchPanel.add(new JLabel("Min: ₹"), gbc);
        gbc.gridx = 1;
        searchPanel.add(minPriceSpinner, gbc);
        gbc.gridx = 2;
        maxPriceSpinner = new JSpinner(new SpinnerNumberModel(5000, 0, 10000, 50));
        maxPriceSpinner.setFont(new Font("Segoe UI", Font.PLAIN, 14));
        searchPanel.add(new JLabel("Max: ₹"), gbc);
        gbc.gridx = 2;
        searchPanel.add(maxPriceSpinner, gbc);

        gbc.gridx = 3;
        searchPanel.add(new JLabel("🔀 Sort By:"), gbc);
        gbc.gridx = 4;
        sortComboBox = new JComboBox<>(new String[]{"Price (Low to High)", "Price (High to Low)", "Departure Time", "Duration"});
        sortComboBox.setFont(new Font("Segoe UI", Font.PLAIN, 14));
        searchPanel.add(sortComboBox, gbc);

        // Row 4: Search Button
        gbc.gridx = 0; gbc.gridy = 3;
        gbc.gridwidth = 5;
        gbc.anchor = GridBagConstraints.CENTER;
        JButton searchButton = createStyledButton("🔍 Search Flights", PRIMARY_COLOR, 16);
        searchButton.setPreferredSize(new Dimension(200, 40));
        searchButton.addActionListener(e -> searchFlights());
        searchPanel.add(searchButton, gbc);

        JPanel wrapper = new JPanel(new BorderLayout());
        wrapper.setBorder(new EmptyBorder(10, 10, 10, 10));
        wrapper.setBackground(BACKGROUND_COLOR);
        wrapper.add(searchPanel, BorderLayout.CENTER);
        add(wrapper, BorderLayout.NORTH);
    }

    private void createResultsPanel() {
        JPanel resultsPanel = new JPanel(new BorderLayout());
        resultsPanel.setBackground(CARD_COLOR);
        resultsPanel.setBorder(new TitledBorder(
            new EmptyBorder(10, 10, 10, 10),
            "✈️ Available Flights",
            TitledBorder.LEFT,
            TitledBorder.TOP,
            new Font("Segoe UI", Font.BOLD, 16),
            PRIMARY_COLOR
        ));

        // Enhanced table with more columns - shorter names for readability
        String[] columnNames = {
            "Flight", "Airline", "From", "To", 
            "Dep", "Arr", "Duration", "Aircraft", 
            "Class", "Price (₹)", "Seats", "Status", "Action"
        };
        tableModel = new DefaultTableModel(columnNames, 0) {
            @Override
            public boolean isCellEditable(int row, int column) {
                return column == 12; // Only Action column is editable
            }
        };

        resultTable = new JTable(tableModel);
        resultTable.setRowHeight(40);
        resultTable.setFont(new Font("Segoe UI", Font.PLAIN, 13));
        resultTable.setSelectionBackground(new Color(227, 242, 253));
        resultTable.setSelectionForeground(PRIMARY_COLOR);
        resultTable.setGridColor(new Color(224, 224, 224));
        resultTable.setShowGrid(true);
        resultTable.setIntercellSpacing(new Dimension(5, 5));
        resultTable.setAutoResizeMode(JTable.AUTO_RESIZE_OFF);
        
        // Enhanced table header - more readable
        resultTable.getTableHeader().setFont(new Font("Segoe UI", Font.BOLD, 14));
        resultTable.getTableHeader().setBackground(PRIMARY_COLOR);
        resultTable.getTableHeader().setForeground(Color.WHITE);
        resultTable.getTableHeader().setReorderingAllowed(false);
        resultTable.getTableHeader().setPreferredSize(new Dimension(0, 45));
        // Make header text more readable with better spacing
        resultTable.getTableHeader().setBorder(BorderFactory.createEmptyBorder(5, 5, 5, 5));
        
        // Center align all columns by default
        DefaultTableCellRenderer centerRenderer = new DefaultTableCellRenderer();
        centerRenderer.setHorizontalAlignment(JLabel.CENTER);
        
        // Right align for numeric columns (Price, Seats)
        DefaultTableCellRenderer rightRenderer = new DefaultTableCellRenderer();
        rightRenderer.setHorizontalAlignment(JLabel.RIGHT);
        
        // Custom renderer for Status column with colors
        DefaultTableCellRenderer statusRenderer = new DefaultTableCellRenderer() {
            @Override
            public Component getTableCellRendererComponent(JTable table, Object value,
                    boolean isSelected, boolean hasFocus, int row, int column) {
                Component c = super.getTableCellRendererComponent(table, value, isSelected, hasFocus, row, column);
                String status = value.toString();
                if (status.contains("Available")) {
                    c.setBackground(isSelected ? table.getSelectionBackground() : new Color(232, 245, 233));
                    c.setForeground(isSelected ? table.getSelectionForeground() : new Color(27, 94, 32));
                    ((JLabel) c).setFont(new Font("Segoe UI", Font.BOLD, 12));
                } else if (status.contains("Limited")) {
                    c.setBackground(isSelected ? table.getSelectionBackground() : new Color(255, 243, 224));
                    c.setForeground(isSelected ? table.getSelectionForeground() : new Color(230, 126, 34));
                    ((JLabel) c).setFont(new Font("Segoe UI", Font.BOLD, 12));
                } else if (status.contains("Full")) {
                    c.setBackground(isSelected ? table.getSelectionBackground() : new Color(255, 235, 238));
                    c.setForeground(isSelected ? table.getSelectionForeground() : new Color(198, 40, 40));
                    ((JLabel) c).setFont(new Font("Segoe UI", Font.BOLD, 12));
                } else {
                    c.setBackground(isSelected ? table.getSelectionBackground() : Color.WHITE);
                }
                ((JLabel) c).setHorizontalAlignment(JLabel.CENTER);
                return c;
            }
        };
        
        // Custom renderer for Price column with currency formatting
        DefaultTableCellRenderer priceRenderer = new DefaultTableCellRenderer() {
            @Override
            public Component getTableCellRendererComponent(JTable table, Object value,
                    boolean isSelected, boolean hasFocus, int row, int column) {
                Component c = super.getTableCellRendererComponent(table, value, isSelected, hasFocus, row, column);
                ((JLabel) c).setHorizontalAlignment(JLabel.RIGHT);
                ((JLabel) c).setFont(new Font("Segoe UI", Font.BOLD, 13));
                if (!isSelected) {
                    c.setForeground(new Color(25, 118, 210));
                }
                return c;
            }
        };
        
        // Set renderers for specific columns
        resultTable.getColumnModel().getColumn(9).setCellRenderer(priceRenderer); // Price
        resultTable.getColumnModel().getColumn(10).setCellRenderer(rightRenderer); // Seats
        resultTable.getColumnModel().getColumn(4).setCellRenderer(centerRenderer); // Departure
        resultTable.getColumnModel().getColumn(5).setCellRenderer(centerRenderer); // Arrival
        resultTable.getColumnModel().getColumn(6).setCellRenderer(centerRenderer); // Duration
        resultTable.getColumnModel().getColumn(11).setCellRenderer(statusRenderer); // Status

        // Add selection listener for details
        resultTable.getSelectionModel().addListSelectionListener(e -> {
            if (!e.getValueIsAdjusting()) {
                showFlightDetails();
            }
        });

        // Add mouse listener for row selection
        resultTable.addMouseListener(new MouseAdapter() {
            @Override
            public void mouseClicked(MouseEvent e) {
                if (e.getClickCount() == 2) {
                    showFlightDetails();
                }
            }
        });

        // Set optimized column widths for better display with shorter headers
        resultTable.getColumnModel().getColumn(0).setPreferredWidth(100);  // Flight
        resultTable.getColumnModel().getColumn(1).setPreferredWidth(120);  // Airline
        resultTable.getColumnModel().getColumn(2).setPreferredWidth(90);   // From
        resultTable.getColumnModel().getColumn(3).setPreferredWidth(90);    // To
        resultTable.getColumnModel().getColumn(4).setPreferredWidth(80);   // Dep
        resultTable.getColumnModel().getColumn(5).setPreferredWidth(80);   // Arr
        resultTable.getColumnModel().getColumn(6).setPreferredWidth(85);    // Duration
        resultTable.getColumnModel().getColumn(7).setPreferredWidth(110);   // Aircraft
        resultTable.getColumnModel().getColumn(8).setPreferredWidth(90);    // Class
        resultTable.getColumnModel().getColumn(9).setPreferredWidth(100);   // Price (₹)
        resultTable.getColumnModel().getColumn(10).setPreferredWidth(70);   // Seats
        resultTable.getColumnModel().getColumn(11).setPreferredWidth(100);  // Status
        resultTable.getColumnModel().getColumn(12).setPreferredWidth(100);  // Action

        JScrollPane scrollPane = new JScrollPane(resultTable);
        scrollPane.setBorder(BorderFactory.createEmptyBorder());
        resultsPanel.add(scrollPane, BorderLayout.CENTER);

        JPanel wrapper = new JPanel(new BorderLayout());
        wrapper.setBorder(new EmptyBorder(10, 10, 10, 10));
        wrapper.setBackground(BACKGROUND_COLOR);
        wrapper.add(resultsPanel, BorderLayout.CENTER);
        add(wrapper, BorderLayout.CENTER);
    }

    private void createDetailsPanel() {
        JPanel detailsPanel = new JPanel(new BorderLayout());
        detailsPanel.setBackground(CARD_COLOR);
        detailsPanel.setBorder(new TitledBorder(
            new EmptyBorder(10, 10, 10, 10),
            "📋 Flight Details",
            TitledBorder.LEFT,
            TitledBorder.TOP,
            new Font("Segoe UI", Font.BOLD, 16),
            PRIMARY_COLOR
        ));
        detailsPanel.setPreferredSize(new Dimension(350, 0));

        detailsArea = new JTextArea();
        detailsArea.setEditable(false);
        detailsArea.setFont(new Font("Segoe UI", Font.PLAIN, 13));
        detailsArea.setBackground(new Color(250, 250, 250));
        detailsArea.setBorder(new EmptyBorder(10, 10, 10, 10));
        detailsArea.setText("Select a flight to view detailed information...");
        detailsArea.setLineWrap(true);
        detailsArea.setWrapStyleWord(true);

        JScrollPane detailsScroll = new JScrollPane(detailsArea);
        detailsScroll.setBorder(BorderFactory.createEmptyBorder());
        detailsPanel.add(detailsScroll, BorderLayout.CENTER);

        // Booking button panel
        JPanel buttonPanel = new JPanel(new FlowLayout());
        buttonPanel.setBackground(CARD_COLOR);
        JButton bookButton = createStyledButton("🎫 Book Now", ACCENT_COLOR, 14);
        bookButton.setPreferredSize(new Dimension(150, 35));
        bookButton.addActionListener(e -> bookFlight());
        buttonPanel.add(bookButton);
        detailsPanel.add(buttonPanel, BorderLayout.SOUTH);

        JPanel wrapper = new JPanel(new BorderLayout());
        wrapper.setBorder(new EmptyBorder(10, 10, 10, 10));
        wrapper.setBackground(BACKGROUND_COLOR);
        wrapper.add(detailsPanel, BorderLayout.CENTER);
        add(wrapper, BorderLayout.EAST);
    }

    private void createStatusBar() {
        JPanel statusPanel = new JPanel(new BorderLayout());
        statusPanel.setBackground(new Color(66, 66, 66));
        statusPanel.setBorder(new EmptyBorder(5, 15, 5, 15));

        statusLabel = new JLabel("Ready to search flights");
        statusLabel.setForeground(Color.WHITE);
        statusLabel.setFont(new Font("Segoe UI", Font.PLAIN, 12));
        statusPanel.add(statusLabel, BorderLayout.WEST);

        JLabel versionLabel = new JLabel("Hex Travel v2.0 | Premium Edition");
        versionLabel.setForeground(new Color(200, 200, 200));
        versionLabel.setFont(new Font("Segoe UI", Font.PLAIN, 11));
        statusPanel.add(versionLabel, BorderLayout.EAST);

        add(statusPanel, BorderLayout.SOUTH);
    }

    private JButton createStyledButton(String text, Color bgColor, int fontSize) {
        JButton button = new JButton(text);
        button.setBackground(bgColor);
        button.setForeground(Color.WHITE);
        button.setFont(new Font("Segoe UI", Font.BOLD, fontSize));
        button.setFocusPainted(false);
        button.setBorderPainted(false);
        button.setCursor(new Cursor(Cursor.HAND_CURSOR));
        button.addMouseListener(new MouseAdapter() {
            @Override
            public void mouseEntered(MouseEvent e) {
                button.setBackground(bgColor.darker());
            }
            @Override
            public void mouseExited(MouseEvent e) {
                button.setBackground(bgColor);
            }
        });
        return button;
    }

    private void searchFlights() {
        String source = (String) sourceField.getSelectedItem();
        String dest = (String) destField.getSelectedItem();

        // Enhanced validation with specific error messages
        if ((source == null || source.equals("Select City")) && (dest == null || dest.equals("Select City"))) {
            JOptionPane.showMessageDialog(this, 
                "⚠️ Please select both Source and Destination cities to search for flights.\n\n" +
                "• Select a city from the 'From' dropdown\n" +
                "• Select a city from the 'To' dropdown", 
                "Missing Information", 
                JOptionPane.WARNING_MESSAGE);
            sourceField.requestFocus();
            return;
        } else if (source == null || source.equals("Select City")) {
            JOptionPane.showMessageDialog(this, 
                "⚠️ Please select the Source (From) city from the dropdown.", 
                "Source City Required", 
                JOptionPane.WARNING_MESSAGE);
            sourceField.requestFocus();
            return;
        } else if (dest == null || dest.equals("Select City")) {
            JOptionPane.showMessageDialog(this, 
                "⚠️ Please select the Destination (To) city from the dropdown.", 
                "Destination City Required", 
                JOptionPane.WARNING_MESSAGE);
            destField.requestFocus();
            return;
        } else if (source.equals(dest)) {
            JOptionPane.showMessageDialog(this, 
                "⚠️ Source and Destination cities cannot be the same.\n\nPlease select different cities.", 
                "Invalid Selection", 
                JOptionPane.WARNING_MESSAGE);
            return;
        }

        statusLabel.setText("Searching flights...");
        tableModel.setRowCount(0);
        detailsArea.setText("Searching for flights...");

        // Fetch from Database
        currentFlights = flightDAO.searchFlights(source, dest);

        if (currentFlights.isEmpty()) {
            statusLabel.setText("No flights found for this route.");
            JOptionPane.showMessageDialog(this, 
                "No flights found for " + source + " to " + dest + ".", 
                "No Results", 
                JOptionPane.INFORMATION_MESSAGE);
            detailsArea.setText("No flights available for the selected route.\n\nPlease try:\n- Different cities\n- Different dates\n- Check spelling");
        } else {
            // Apply filters
            applyFilters();
            statusLabel.setText("Found " + currentFlights.size() + " flight(s) - Showing " + filteredFlights.size() + " after filters");
        }
    }

    private void applyFilters() {
        // Clear previous filtered results
        tableModel.setRowCount(0);
        filteredFlights.clear();
        
        // Filter by price range
        double minPrice = ((Number) minPriceSpinner.getValue()).doubleValue();
        double maxPrice = ((Number) maxPriceSpinner.getValue()).doubleValue();
        
        // Filter by class
        String selectedClass = (String) classComboBox.getSelectedItem();
        boolean filterByClass = !selectedClass.equals("All");

        // Add rows to the table with enhanced information
        for (Flight f : currentFlights) {
            // Price filter
            if (f.getPrice() < minPrice || f.getPrice() > maxPrice) {
                continue;
            }

            // Class filter
            if (filterByClass && !f.getFlightClass().equalsIgnoreCase(selectedClass)) {
                continue;
            }

            // Generate departure and arrival times (if not available, use defaults)
            String departure = f.getDepartureTime() != null ? 
                f.getDepartureTime().toString().substring(0, 5) : "08:00";
            String arrival = f.getArrivalTime() != null ? 
                f.getArrivalTime().toString().substring(0, 5) : "10:30";
            String duration = f.getDuration();
            if (duration == null || duration.equals("N/A")) {
                duration = calculateDuration(departure, arrival);
            }

            // Status based on seats
            String status;
            Color statusColor;
            if (f.getSeatsAvailable() > 10) {
                status = "✓ Available";
                statusColor = ACCENT_COLOR;
            } else if (f.getSeatsAvailable() > 0) {
                status = "⚠ Limited";
                statusColor = Color.ORANGE;
            } else {
                status = "✗ Full";
                statusColor = Color.RED;
            }

            Object[] row = {
                f.getFlightNumber(),
                f.getAirline(),
                f.getSource(),
                f.getDestination(),
                departure,
                arrival,
                duration,
                f.getAircraftType(),
                f.getFlightClass(),
                String.format("%.2f", f.getPrice()),
                f.getSeatsAvailable(),
                status,
                "View Details"
            };
            tableModel.addRow(row);
            filteredFlights.add(f); // Store filtered flight for later reference
        }

        // Apply sorting
        applySorting();
    }

    private String calculateDuration(String dep, String arr) {
        try {
            String[] depParts = dep.split(":");
            String[] arrParts = arr.split(":");
            int depMin = Integer.parseInt(depParts[0]) * 60 + Integer.parseInt(depParts[1]);
            int arrMin = Integer.parseInt(arrParts[0]) * 60 + Integer.parseInt(arrParts[1]);
            int diff = arrMin - depMin;
            if (diff < 0) diff += 24 * 60; // Handle next day
            int hours = diff / 60;
            int minutes = diff % 60;
            return hours + "h " + minutes + "m";
        } catch (Exception e) {
            return "2h 30m";
        }
    }

    private void applySorting() {
        String sortBy = (String) sortComboBox.getSelectedItem();
        TableRowSorter<DefaultTableModel> sorter = new TableRowSorter<>(tableModel);
        resultTable.setRowSorter(sorter);

        // Default sort by price (low to high)
        int columnIndex = 9; // Price column
        List<RowSorter.SortKey> sortKeys = new ArrayList<>();
        
        if (sortBy.contains("High to Low")) {
            sortKeys.add(new RowSorter.SortKey(columnIndex, SortOrder.DESCENDING));
        } else if (sortBy.contains("Departure Time")) {
            sortKeys.add(new RowSorter.SortKey(4, SortOrder.ASCENDING));
        } else if (sortBy.contains("Duration")) {
            sortKeys.add(new RowSorter.SortKey(6, SortOrder.ASCENDING));
        } else {
            sortKeys.add(new RowSorter.SortKey(columnIndex, SortOrder.ASCENDING));
        }
        
        sorter.setSortKeys(sortKeys);
    }

    private void showFlightDetails() {
        int selectedRow = resultTable.getSelectedRow();
        if (selectedRow < 0 || filteredFlights.isEmpty()) {
            return;
        }

        int modelRow = resultTable.convertRowIndexToModel(selectedRow);
        if (modelRow < 0 || modelRow >= filteredFlights.size()) {
            return;
        }

        Flight flight = filteredFlights.get(modelRow);
        
        StringBuilder details = new StringBuilder();
        details.append("═══════════════════════════════════\n");
        details.append("   FLIGHT DETAILS\n");
        details.append("═══════════════════════════════════\n\n");
        
        details.append("✈️ Flight Number: ").append(flight.getFlightNumber()).append("\n");
        details.append("🏢 Airline: ").append(flight.getAirline()).append("\n");
        details.append("✈️ Aircraft: ").append(flight.getAircraftType()).append("\n\n");
        
        details.append("📍 Route Information:\n");
        details.append("   From: ").append(flight.getSource()).append("\n");
        details.append("   Airport: ").append(flight.getSourceAirport()).append("\n");
        details.append("   To: ").append(flight.getDestination()).append("\n");
        details.append("   Airport: ").append(flight.getDestinationAirport()).append("\n\n");
        
        details.append("🕐 Schedule:\n");
        details.append("   Date: ").append(flight.getTravelDate()).append("\n");
        if (flight.getDepartureTime() != null) {
            details.append("   Departure: ").append(flight.getDepartureTime().toString().substring(0, 5)).append("\n");
        } else {
            details.append("   Departure: 08:00\n");
        }
        if (flight.getArrivalTime() != null) {
            details.append("   Arrival: ").append(flight.getArrivalTime().toString().substring(0, 5)).append("\n");
        } else {
            details.append("   Arrival: 10:30\n");
        }
        details.append("   Duration: ").append(flight.getDuration()).append("\n\n");
        
        details.append("💺 Class & Availability:\n");
        details.append("   Class: ").append(flight.getFlightClass()).append("\n");
        details.append("   Seats Available: ").append(flight.getSeatsAvailable()).append("\n\n");
        
        details.append("💰 Pricing:\n");
        details.append("   Price: ₹").append(String.format("%.2f", flight.getPrice())).append("\n");
        details.append("   Total: ₹").append(String.format("%.2f", flight.getPrice())).append("\n\n");
        
        details.append("═══════════════════════════════════\n");
        details.append("Click 'Book Now' to proceed with booking");

        detailsArea.setText(details.toString());
    }

    private void bookFlight() {
        int selectedRow = resultTable.getSelectedRow();
        if (selectedRow < 0) {
            JOptionPane.showMessageDialog(this, 
                "Please select a flight to book.", 
                "No Selection", 
                JOptionPane.WARNING_MESSAGE);
            return;
        }

        int modelRow = resultTable.convertRowIndexToModel(selectedRow);
        if (modelRow < 0 || modelRow >= filteredFlights.size()) {
            return;
        }

        Flight flight = filteredFlights.get(modelRow);
        
        if (flight.getSeatsAvailable() <= 0) {
            JOptionPane.showMessageDialog(this, 
                "Sorry, this flight is fully booked.", 
                "Booking Unavailable", 
                JOptionPane.ERROR_MESSAGE);
            return;
        }

        int confirm = JOptionPane.showConfirmDialog(this,
            "Confirm booking for:\n" +
            "Flight: " + flight.getFlightNumber() + "\n" +
            "Route: " + flight.getSource() + " → " + flight.getDestination() + "\n" +
            "Price: ₹" + String.format("%.2f", flight.getPrice()) + "\n\n" +
            "Proceed with booking?",
            "Confirm Booking",
            JOptionPane.YES_NO_OPTION,
            JOptionPane.QUESTION_MESSAGE);

        if (confirm == JOptionPane.YES_OPTION) {
            JOptionPane.showMessageDialog(this,
                "✅ Booking confirmed!\n\n" +
                "Flight: " + flight.getFlightNumber() + "\n" +
                "Your booking details will be sent to your email.\n" +
                "Thank you for choosing Hex Travel!",
                "Booking Successful",
                JOptionPane.INFORMATION_MESSAGE);
            statusLabel.setText("Booking confirmed for " + flight.getFlightNumber());
        }
    }

    public static void main(String[] args) {
        // Set Look and Feel for better appearance
        try {
            UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName());
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        SwingUtilities.invokeLater(() -> {
            new MainApp();
        });
    }
}