<%@ page import="java.util.List" %>
<%@ page import="model.Flight" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
        return;
    }
    List<Flight> flights = (List<Flight>) request.getAttribute("flights");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Flights</title>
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
    <div class="mb-8">
        <h2 class="text-3xl font-bold text-slate-900">Manage Flights</h2>
        <p class="text-slate-500 mt-1">Add new flights or modify the existing flight schedule.</p>
    </div>

    <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden mb-10">
        <div class="bg-blue-600 px-6 py-4 border-b border-blue-700">
            <h3 class="text-lg font-bold text-white">Add New Flight</h3>
        </div>
        <div class="p-6">
            <form action="${pageContext.request.contextPath}/admin" method="post" class="grid grid-cols-1 md:grid-cols-4 gap-6 items-end">
                <input type="hidden" name="action" value="addFlight">
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Airline</label>
                    <input type="text" name="airline" placeholder="e.g. Air India" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Source</label>
                    <input type="text" name="source" placeholder="e.g. Mumbai" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Destination</label>
                    <input type="text" name="destination" placeholder="e.g. Bengaluru" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Departure Time</label>
                    <input type="datetime-local" name="departureTime" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm text-slate-700 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Arrival Time</label>
                    <input type="datetime-local" name="arrivalTime" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm text-slate-700 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Price (Rs.)</label>
                    <input type="number" step="0.01" name="price" placeholder="0.00" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Total Seats</label>
                    <input type="number" name="seatsAvailable" placeholder="150" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <button type="submit" class="w-full flex justify-center py-2 px-4 border border-transparent rounded-md shadow-sm text-sm font-bold text-white bg-blue-600 hover:bg-blue-700 focus:outline-none transition-colors">
                        Add Flight
                    </button>
                </div>
            </form>
        </div>
    </div>

    <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden">
        <div class="bg-slate-800 px-6 py-4 border-b border-slate-900">
            <h3 class="text-lg font-bold text-white">Existing Flights</h3>
        </div>
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-slate-200">
                <thead class="bg-slate-50 text-slate-700">
                <tr>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">ID</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Airline</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Route</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Departure</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Arrival</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Price</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Seats</th>
                    <th scope="col" class="px-6 py-3 text-left text-xs font-semibold uppercase tracking-wider">Actions</th>
                </tr>
                </thead>
                <tbody class="bg-white divide-y divide-slate-200">
                <% if (flights != null && !flights.isEmpty()) {
                       for (Flight flight : flights) { %>
                <tr class="hover:bg-slate-50 transition-colors">
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-500 font-medium">#<%= flight.getFlightId() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-900 font-bold"><%= flight.getAirline() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= flight.getSource() %> &rarr; <%= flight.getDestination() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= flight.getDepartureTime() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= flight.getArrivalTime() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-green-600">Rs. <%= flight.getPrice() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= flight.getSeatsAvailable() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm">
                        <div class="flex space-x-2">
                            <a href="${pageContext.request.contextPath}/admin?action=edit&flightId=<%= flight.getFlightId() %>" class="bg-yellow-500 hover:bg-yellow-600 text-white px-3 py-1 rounded-md text-xs font-medium transition-colors shadow-sm">Edit</a>
                            <a href="${pageContext.request.contextPath}/admin?action=delete&flightId=<%= flight.getFlightId() %>"
                               onclick="return confirm('Delete this flight?');"
                               class="bg-red-600 hover:bg-red-700 text-white px-3 py-1 rounded-md text-xs font-medium transition-colors shadow-sm">Delete</a>
                        </div>
                    </td>
                </tr>
                <%     }
                   } else { %>
                <tr><td colspan="8" class="px-6 py-10 text-center text-slate-500 text-sm italic">No flights available.</td></tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
