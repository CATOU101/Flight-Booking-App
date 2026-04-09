package controller;

import dao.FlightDAO;
import model.Flight;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import java.util.List;

@WebServlet("/flights")
public class FlightSearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private transient FlightDAO flightDAO;

    @Override
    public void init() throws ServletException {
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
        if ("all".equalsIgnoreCase(action)) {
            request.setAttribute("flights", flightDAO.getAllFlights());
            request.getRequestDispatcher("/flightResults.jsp").forward(request, response);
            return;
        }

        request.getRequestDispatcher("/searchFlights.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = session != null ? (User) session.getAttribute("user") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        String travelDate = request.getParameter("travelDate");

        java.sql.Date sqlDate = null;
        if (travelDate != null && !travelDate.trim().isEmpty()) {
            try {
                // Assuming format yyyy-MM-dd standard from HTML5 date picker
                sqlDate = java.sql.Date.valueOf(travelDate);
            } catch (IllegalArgumentException e) {
                // If the browser subagent or user submits an invalid format like mm/dd/yyyy
                try {
                    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("MM/dd/yyyy");
                    java.util.Date parsed = sdf.parse(travelDate);
                    sqlDate = new java.sql.Date(parsed.getTime());
                } catch (Exception ex) {
                    // Fallback to current date or handle error
                    sqlDate = new java.sql.Date(System.currentTimeMillis());
                }
            }
        } else {
            sqlDate = new java.sql.Date(System.currentTimeMillis());
        }

        List<Flight> flights = flightDAO.searchFlights(source, destination, sqlDate);
        request.setAttribute("flights", flights);
        request.setAttribute("source", source);
        request.setAttribute("destination", destination);
        request.setAttribute("travelDate", travelDate);

        if ("true".equals(request.getParameter("ajax"))) {
            request.getRequestDispatcher("/flightResultsPartial.jsp").forward(request, response);
            return;
        }

        request.getRequestDispatcher("/flightResults.jsp").forward(request, response);
    }
}
