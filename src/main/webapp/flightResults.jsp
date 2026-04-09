<%@ page import="java.util.List" %>
<%@ page import="model.Flight" %>
<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    List<Flight> flights = (List<Flight>) request.getAttribute("flights");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Flight Results</title>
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
        <div>
            <h2 class="text-3xl font-bold text-slate-900">Available Flights</h2>
            <% if (request.getAttribute("source") != null) { %>
            <p class="text-slate-500 mt-1"><%= request.getAttribute("source") %> &rarr; <%= request.getAttribute("destination") %> on <%= request.getAttribute("travelDate") %></p>
            <% } %>
        </div>
    </div>
    
    <% String errorMessage = (String) session.getAttribute("errorMessage");
       if (errorMessage != null) { %>
    <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-6" role="alert">
        <span class="block sm:inline"><%= errorMessage %></span>
    </div>
    <% session.removeAttribute("errorMessage"); } %>

    <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden mt-6">
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-slate-200">
                <thead class="bg-slate-800 text-white">
                <tr>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Flight ID</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Airline</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Route</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Departure</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Arrival</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Price</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Seats</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Book</th>
                </tr>
                </thead>
                <tbody class="bg-white divide-y divide-slate-200">
                <% if (flights != null && !flights.isEmpty()) {
                       for (Flight flight : flights) { %>
                <tr class="hover:bg-slate-50 transition-colors">
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-500 font-medium">#<%= flight.getFlightId() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-900 font-semibold"><%= flight.getAirline() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= flight.getSource() %> to <%= flight.getDestination() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= flight.getDepartureTime() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= flight.getArrivalTime() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm font-bold text-green-600">Rs. <%= flight.getPrice() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= flight.getSeatsAvailable() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm">
                        <form action="${pageContext.request.contextPath}/booking" method="post" class="flex gap-2">
                            <input type="hidden" name="flightId" value="<%= flight.getFlightId() %>">
                            <input type="number" class="w-16 px-2 py-1 border border-slate-300 rounded-md text-sm focus:ring-blue-500 focus:border-blue-500" min="1" max="<%= flight.getSeatsAvailable() %>" name="seats" value="1" required>
                            <button type="submit" class="bg-green-600 hover:bg-green-700 text-white px-3 py-1 rounded-md text-sm font-medium transition-colors shadow-sm">Book</button>
                        </form>
                    </td>
                </tr>
                <%     }
                   } else { %>
                <tr>
                    <td colspan="8" class="px-6 py-8 text-center text-slate-500 text-sm">No flights found for the selected route and date.</td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
