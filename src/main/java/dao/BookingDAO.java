package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import model.Booking;
import model.Flight;
import model.User;
import util.DBConnection;

public class BookingDAO {
    public boolean createBooking(int userId, int flightId, int seats) {
        String flightSql = "SELECT seats_available FROM flights WHERE flight_id = ?";
        String updateSeatsSql = "UPDATE flights SET seats_available = seats_available - ? WHERE flight_id = ? AND seats_available >= ?";
        String bookingSql = "INSERT INTO bookings(user_id, flight_id, seats, booking_date, status) VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection()) {
            connection.setAutoCommit(false);

            try (PreparedStatement flightStatement = connection.prepareStatement(flightSql)) {
                flightStatement.setInt(1, flightId);

                try (ResultSet resultSet = flightStatement.executeQuery()) {
                    if (!resultSet.next() || resultSet.getInt("seats_available") < seats) {
                        connection.rollback();
                        return false;
                    }
                }
            }

            try (PreparedStatement updateStatement = connection.prepareStatement(updateSeatsSql)) {
                updateStatement.setInt(1, seats);
                updateStatement.setInt(2, flightId);
                updateStatement.setInt(3, seats);

                if (updateStatement.executeUpdate() == 0) {
                    connection.rollback();
                    return false;
                }
            }

            try (PreparedStatement bookingStatement = connection.prepareStatement(bookingSql)) {
                bookingStatement.setInt(1, userId);
                bookingStatement.setInt(2, flightId);
                bookingStatement.setInt(3, seats);
                bookingStatement.setTimestamp(4, new Timestamp(System.currentTimeMillis()));
                bookingStatement.setString(5, "BOOKED");
                bookingStatement.executeUpdate();
            }

            connection.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Booking> getBookingsByUserId(int userId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.booking_id, b.user_id, b.flight_id, b.seats, b.booking_date, b.status, "
                + "f.flight_id AS f_flight_id, f.airline, f.source, f.destination, f.departure_time, f.arrival_time, f.price, f.seats_available "
                + "FROM bookings b JOIN flights f ON b.flight_id = f.flight_id WHERE b.user_id = ? ORDER BY b.booking_date DESC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, userId);

            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                while (resultSet.next()) {
                    Booking booking = mapBooking(resultSet);
                    booking.setFlight(mapFlight(resultSet));
                    bookings.add(booking);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return bookings;
    }

    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.booking_id, b.user_id, b.flight_id, b.seats, b.booking_date, b.status, "
                + "u.id AS u_id, u.name, u.email, u.password, u.phone, "
                + "f.flight_id AS f_flight_id, f.airline, f.source, f.destination, f.departure_time, f.arrival_time, f.price, f.seats_available "
                + "FROM bookings b "
                + "JOIN users u ON b.user_id = u.id "
                + "JOIN flights f ON b.flight_id = f.flight_id "
                + "ORDER BY b.booking_date DESC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql);
             ResultSet resultSet = preparedStatement.executeQuery()) {

            while (resultSet.next()) {
                Booking booking = mapBooking(resultSet);
                booking.setUser(mapUser(resultSet));
                booking.setFlight(mapFlight(resultSet));
                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return bookings;
    }

    public boolean cancelBooking(int bookingId, int userId) {
        String bookingSql = "SELECT flight_id, seats, status FROM bookings WHERE booking_id = ? AND user_id = ?";
        String updateStatusSql = "UPDATE bookings SET status = 'CANCELLED' WHERE booking_id = ? AND user_id = ? AND status = 'BOOKED'";
        String restoreSql = "UPDATE flights SET seats_available = seats_available + ? WHERE flight_id = ?";

        try (Connection connection = DBConnection.getConnection()) {
            connection.setAutoCommit(false);
            int flightId;
            int seats;

            try (PreparedStatement bookingStatement = connection.prepareStatement(bookingSql)) {
                bookingStatement.setInt(1, bookingId);
                bookingStatement.setInt(2, userId);

                try (ResultSet resultSet = bookingStatement.executeQuery()) {
                    if (!resultSet.next()) {
                        connection.rollback();
                        return false;
                    }
                    if (!"BOOKED".equalsIgnoreCase(resultSet.getString("status"))) {
                        connection.rollback();
                        return false;
                    }
                    flightId = resultSet.getInt("flight_id");
                    seats = resultSet.getInt("seats");
                }
            }

            try (PreparedStatement statusStatement = connection.prepareStatement(updateStatusSql)) {
                statusStatement.setInt(1, bookingId);
                statusStatement.setInt(2, userId);
                if (statusStatement.executeUpdate() == 0) {
                    connection.rollback();
                    return false;
                }
            }

            try (PreparedStatement restoreStatement = connection.prepareStatement(restoreSql)) {
                restoreStatement.setInt(1, seats);
                restoreStatement.setInt(2, flightId);
                restoreStatement.executeUpdate();
            }

            connection.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    private Booking mapBooking(ResultSet resultSet) throws SQLException {
        Booking booking = new Booking();
        booking.setBookingId(resultSet.getInt("booking_id"));
        booking.setUserId(resultSet.getInt("user_id"));
        booking.setFlightId(resultSet.getInt("flight_id"));
        booking.setSeats(resultSet.getInt("seats"));
        booking.setBookingDate(resultSet.getTimestamp("booking_date"));
        booking.setStatus(resultSet.getString("status"));
        return booking;
    }

    private Flight mapFlight(ResultSet resultSet) throws SQLException {
        Flight flight = new Flight();
        flight.setFlightId(resultSet.getInt("f_flight_id"));
        flight.setAirline(resultSet.getString("airline"));
        flight.setSource(resultSet.getString("source"));
        flight.setDestination(resultSet.getString("destination"));
        flight.setDepartureTime(resultSet.getTimestamp("departure_time"));
        flight.setArrivalTime(resultSet.getTimestamp("arrival_time"));
        flight.setPrice(resultSet.getBigDecimal("price"));
        flight.setSeatsAvailable(resultSet.getInt("seats_available"));
        return flight;
    }

    private User mapUser(ResultSet resultSet) throws SQLException {
        User user = new User();
        user.setId(resultSet.getInt("u_id"));
        user.setName(resultSet.getString("name"));
        user.setEmail(resultSet.getString("email"));
        user.setPassword(resultSet.getString("password"));
        user.setPhone(resultSet.getString("phone"));
        return user;
    }
}
