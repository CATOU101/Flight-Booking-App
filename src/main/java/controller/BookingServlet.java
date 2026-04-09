package controller;

import java.io.IOException;

import dao.BookingDAO;
import dao.FlightDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private transient BookingDAO bookingDAO;
    private transient FlightDAO flightDAO;

    @Override
    public void init() throws ServletException {
        bookingDAO = new BookingDAO();
        flightDAO = new FlightDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if ("history".equalsIgnoreCase(action)) {
            request.setAttribute("bookings", bookingDAO.getBookingsByUserId(user.getId()));
            request.getRequestDispatcher("/bookingHistory.jsp").forward(request, response);
            return;
        }

        if ("cancel".equalsIgnoreCase(action)) {
            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            boolean cancelled = bookingDAO.cancelBooking(bookingId, user.getId());
            session.setAttribute(cancelled ? "successMessage" : "errorMessage",cancelled ? "Booking cancelled successfully." : "Unable to cancel booking.");
            response.sendRedirect(request.getContextPath() + "/booking?action=history");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/userDashboard.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int flightId = Integer.parseInt(request.getParameter("flightId"));
        int seats = Integer.parseInt(request.getParameter("seats"));

        boolean booked = bookingDAO.createBooking(user.getId(), flightId, seats);

        if (booked) {
            request.setAttribute("flight", flightDAO.getFlightById(flightId));
            request.setAttribute("seats", seats);
            request.getRequestDispatcher("/bookingSuccess.jsp").forward(request, response);
        } else {
            request.getSession().setAttribute("errorMessage", "Booking failed. Seats may no longer be available.");
            response.sendRedirect(request.getContextPath() + "/flights?action=all");
        }
    }
}
