package dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import model.Flight;
import util.DBConnection;

public class FlightDAO {
    public List<Flight> searchFlights(String source, String destination, Date travelDate) {
        List<Flight> flights = new ArrayList<>();
        String sql = "SELECT flight_id, airline, source, destination, departure_time, arrival_time, price, seats_available "
                + "FROM flights WHERE source = ? AND destination = ? AND DATE(departure_time) = ? AND seats_available > 0 "
                + "ORDER BY departure_time ASC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setString(1, source);
            preparedStatement.setString(2, destination);
            preparedStatement.setDate(3, travelDate);

            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                while (resultSet.next()) {
                    flights.add(mapFlight(resultSet));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return flights;
    }

    public List<Flight> getAllFlights() {
        List<Flight> flights = new ArrayList<>();
        String sql = "SELECT flight_id, airline, source, destination, departure_time, arrival_time, price, seats_available "
                + "FROM flights ORDER BY departure_time ASC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql);
             ResultSet resultSet = preparedStatement.executeQuery()) {

            while (resultSet.next()) {
                flights.add(mapFlight(resultSet));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return flights;
    }

    public Flight getFlightById(int flightId) {
        String sql = "SELECT flight_id, airline, source, destination, departure_time, arrival_time, price, seats_available "
                + "FROM flights WHERE flight_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, flightId);

            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                if (resultSet.next()) {
                    return mapFlight(resultSet);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean addFlight(Flight flight) {
        String sql = "INSERT INTO flights(airline, source, destination, departure_time, arrival_time, price, seats_available) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            fillFlightStatement(preparedStatement, flight);
            return preparedStatement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean updateFlight(Flight flight) {
        String sql = "UPDATE flights SET airline = ?, source = ?, destination = ?, departure_time = ?, arrival_time = ?, "
                + "price = ?, seats_available = ? WHERE flight_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            fillFlightStatement(preparedStatement, flight);
            preparedStatement.setInt(8, flight.getFlightId());
            return preparedStatement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean deleteFlight(int flightId) {
        String sql = "DELETE FROM flights WHERE flight_id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, flightId);
            return preparedStatement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    private void fillFlightStatement(PreparedStatement preparedStatement, Flight flight) throws SQLException {
        preparedStatement.setString(1, flight.getAirline());
        preparedStatement.setString(2, flight.getSource());
        preparedStatement.setString(3, flight.getDestination());
        preparedStatement.setTimestamp(4, flight.getDepartureTime());
        preparedStatement.setTimestamp(5, flight.getArrivalTime());
        preparedStatement.setBigDecimal(6, flight.getPrice());
        preparedStatement.setInt(7, flight.getSeatsAvailable());
    }

    private Flight mapFlight(ResultSet resultSet) throws SQLException {
        Flight flight = new Flight();
        flight.setFlightId(resultSet.getInt("flight_id"));
        flight.setAirline(resultSet.getString("airline"));
        flight.setSource(resultSet.getString("source"));
        flight.setDestination(resultSet.getString("destination"));
        flight.setDepartureTime(resultSet.getTimestamp("departure_time"));
        flight.setArrivalTime(resultSet.getTimestamp("arrival_time"));
        flight.setPrice(resultSet.getBigDecimal("price"));
        flight.setSeatsAvailable(resultSet.getInt("seats_available"));
        return flight;
    }
}
