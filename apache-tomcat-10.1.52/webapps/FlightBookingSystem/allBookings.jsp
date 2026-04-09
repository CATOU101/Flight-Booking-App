<%@ page import="java.util.List" %>
<%@ page import="model.Booking" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
        return;
    }
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Bookings</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-slate-50 text-slate-800">
<nav class="bg-slate-900 border-b border-slate-800 mb-8">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16 items-center">
            <div class="flex-shrink-0">
                <a href="${pageContext.request.contextPath}/admin" class="text-white font-bold text-xl tracking-tight">Admin Dashboard</a>
            </div>
            <div class="flex space-x-4">
                <a href="${pageContext.request.contextPath}/admin" class="text-slate-300 hover:text-white hover:bg-slate-800 px-3 py-2 rounded-md text-sm font-medium transition-colors">Back to Panel</a>
            </div>
        </div>
    </div>
</nav>

<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-12">
    <div class="flex flex-col md:flex-row justify-between items-start md:items-end mb-6 border-b border-slate-200 pb-4">
        <div>
            <h2 class="text-3xl font-bold text-slate-900">All System Bookings</h2>
            <p class="text-slate-500 mt-1">Review all flight bookings made by registered users.</p>
        </div>
    </div>

    <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden">
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-slate-200">
                <thead class="bg-slate-800 text-white">
                <tr>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Booking ID</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">User</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Flight</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Route</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Seats</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Status</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Booked On</th>
                </tr>
                </thead>
                <tbody class="bg-white divide-y divide-slate-200">
                <% if (bookings != null && !bookings.isEmpty()) {
                       for (Booking booking : bookings) { %>
                <tr class="hover:bg-slate-50 transition-colors">
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-500 font-medium">#<%= booking.getBookingId() %></td>
                    <td class="px-6 py-4 whitespace-nowrap">
                        <div class="text-sm font-bold text-slate-900"><%= booking.getUser().getName() %></div>
                        <div class="text-xs text-blue-600"><%= booking.getUser().getEmail() %></div>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-900 font-semibold"><%= booking.getFlight().getAirline() %> <span class="text-slate-400 font-normal">(#<%= booking.getFlight().getFlightId() %>)</span></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= booking.getFlight().getSource() %> &rarr; <%= booking.getFlight().getDestination() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-slate-700"><%= booking.getSeats() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm">
                        <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full <%= "BOOKED".equalsIgnoreCase(booking.getStatus()) ? "bg-green-100 text-green-800" : "bg-slate-100 text-slate-800" %>">
                            <%= booking.getStatus() %>
                        </span>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-500"><%= booking.getBookingDate() %></td>
                </tr>
                <%     }
                   } else { %>
                <tr><td colspan="7" class="px-6 py-10 text-center text-slate-500 text-sm italic">No bookings available.</td></tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
