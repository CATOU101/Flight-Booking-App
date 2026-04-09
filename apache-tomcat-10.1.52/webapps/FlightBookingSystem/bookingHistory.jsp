<%@ page import="java.util.List" %>
<%@ page import="model.Booking" %>
<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking History</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-gray-50 text-slate-800">
<nav class="bg-slate-900 border-b border-slate-800 mb-8">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16 items-center">
            <div class="flex-shrink-0">
                <a href="${pageContext.request.contextPath}/userDashboard.jsp" class="text-white font-bold text-xl tracking-tight">Flight Booking</a>
            </div>
            <div class="flex space-x-4">
                <a href="${pageContext.request.contextPath}/userDashboard.jsp" class="text-slate-300 hover:text-white hover:bg-slate-800 px-3 py-2 rounded-md text-sm font-medium transition-colors">Back to Dashboard</a>
            </div>
        </div>
    </div>
</nav>

<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-12">
    <div class="flex justify-between items-end mb-6 border-b border-slate-200 pb-4">
        <h2 class="text-3xl font-bold text-slate-900">My Bookings</h2>
    </div>

    <% String successMessage = (String) session.getAttribute("successMessage");
       if (successMessage != null) { %>
    <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-6" role="alert">
        <span class="block sm:inline"><%= successMessage %></span>
    </div>
    <% session.removeAttribute("successMessage"); } %>
    <% String errorMessage = (String) session.getAttribute("errorMessage");
       if (errorMessage != null) { %>
    <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-6" role="alert">
        <span class="block sm:inline"><%= errorMessage %></span>
    </div>
    <% session.removeAttribute("errorMessage"); } %>

    <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden">
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-slate-200">
                <thead class="bg-slate-800 text-white">
                <tr>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Booking ID</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Flight</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Route</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Seats</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Status</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Booking Date</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Action</th>
                </tr>
                </thead>
                <tbody class="bg-white divide-y divide-slate-200">
                <% if (bookings != null && !bookings.isEmpty()) {
                       for (Booking booking : bookings) { %>
                <tr class="hover:bg-slate-50 transition-colors">
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-500 font-medium">#<%= booking.getBookingId() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-900 font-semibold"><%= booking.getFlight().getAirline() %> <span class="text-slate-400">(#<%= booking.getFlight().getFlightId() %>)</span></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= booking.getFlight().getSource() %> &rarr; <%= booking.getFlight().getDestination() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= booking.getSeats() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm">
                        <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full <%= "BOOKED".equalsIgnoreCase(booking.getStatus()) ? "bg-green-100 text-green-800" : "bg-slate-100 text-slate-800" %>">
                            <%= booking.getStatus() %>
                        </span>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= booking.getBookingDate() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm">
                        <% if ("BOOKED".equalsIgnoreCase(booking.getStatus())) { %>
                        <a href="${pageContext.request.contextPath}/booking?action=cancel&bookingId=<%= booking.getBookingId() %>"
                           onclick="return confirm('Cancel this booking?');"
                           class="bg-red-600 hover:bg-red-700 text-white px-3 py-1 rounded-md text-sm font-medium transition-colors shadow-sm">Cancel</a>
                        <% } else { %>
                        <span class="text-sm text-slate-400 font-medium italic">Not available</span>
                        <% } %>
                    </td>
                </tr>
                <%     }
                   } else { %>
                <tr>
                    <td colspan="7" class="px-6 py-8 text-center text-slate-500 text-sm">No bookings found.</td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
