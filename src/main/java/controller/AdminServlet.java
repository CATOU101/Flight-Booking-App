package controller;

import dao.BookingDAO;
import dao.FlightDAO;
import dao.UserDAO;
import model.Flight;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private transient FlightDAO flightDAO;
    private transient BookingDAO bookingDAO;
    private transient UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        flightDAO = new FlightDAO();
        bookingDAO = new BookingDAO();
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("logout".equalsIgnoreCase(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
            return;
        }

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
            return;
        }

        if ("flights".equalsIgnoreCase(action)) {
            request.setAttribute("flights", flightDAO.getAllFlights());
            request.getRequestDispatcher("/adminFlights.jsp").forward(request, response);
            return;
        }

        if ("edit".equalsIgnoreCase(action)) {
            int flightId = Integer.parseInt(request.getParameter("flightId"));
            request.setAttribute("flight", flightDAO.getFlightById(flightId));
            request.getRequestDispatcher("/editFlight.jsp").forward(request, response);
            return;
        }

        if ("delete".equalsIgnoreCase(action)) {
            int flightId = Integer.parseInt(request.getParameter("flightId"));
            boolean deleted = flightDAO.deleteFlight(flightId);
            request.getSession().setAttribute(deleted ? "successMessage" : "errorMessage",
                    deleted ? "Flight deleted successfully." : "Unable to delete flight.");
            response.sendRedirect(request.getContextPath() + "/admin?action=flights");
            return;
        }

        if ("bookings".equalsIgnoreCase(action)) {
            request.setAttribute("bookings", bookingDAO.getAllBookings());
            request.getRequestDispatcher("/allBookings.jsp").forward(request, response);
            return;
        }

        if ("users".equalsIgnoreCase(action)) {
            request.setAttribute("users", userDAO.getAllUsers());
            request.getRequestDispatcher("/users.jsp").forward(request, response);
            return;
        }

        request.getRequestDispatcher("/adminDashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equalsIgnoreCase(action)) {
            String adminEmail = getServletContext().getInitParameter("adminEmail");
            String adminPassword = getServletContext().getInitParameter("adminPassword");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            if (adminEmail.equals(email) && adminPassword.equals(password)) {
                request.getSession().setAttribute("adminEmail", email);
                response.sendRedirect(request.getContextPath() + "/admin");
            } else {
                request.setAttribute("errorMessage", "Invalid admin credentials.");
                request.getRequestDispatcher("/adminLogin.jsp").forward(request, response);
            }
            return;
        }

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
            return;
        }

        Flight flight = buildFlight(request);

        if ("addFlight".equalsIgnoreCase(action)) {
            boolean added = flightDAO.addFlight(flight);
            request.getSession().setAttribute(added ? "successMessage" : "errorMessage",
                    added ? "Flight added successfully." : "Unable to add flight.");
            response.sendRedirect(request.getContextPath() + "/admin?action=flights");
            return;
        }

        if ("updateFlight".equalsIgnoreCase(action)) {
            flight.setFlightId(Integer.parseInt(request.getParameter("flightId")));
            boolean updated = flightDAO.updateFlight(flight);
            request.getSession().setAttribute(updated ? "successMessage" : "errorMessage",
                    updated ? "Flight updated successfully." : "Unable to update flight.");
            response.sendRedirect(request.getContextPath() + "/admin?action=flights");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/admin");
    }

    private boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("adminEmail") != null;
    }

    private Flight buildFlight(HttpServletRequest request) {
        Flight flight = new Flight();
        flight.setAirline(request.getParameter("airline"));
        flight.setSource(request.getParameter("source"));
        flight.setDestination(request.getParameter("destination"));
        flight.setDepartureTime(Timestamp.valueOf(request.getParameter("departureTime").replace("T", " ") + ":00"));
        flight.setArrivalTime(Timestamp.valueOf(request.getParameter("arrivalTime").replace("T", " ") + ":00"));
        flight.setPrice(new BigDecimal(request.getParameter("price")));
        flight.setSeatsAvailable(Integer.parseInt(request.getParameter("seatsAvailable")));
        return flight;
    }
}
