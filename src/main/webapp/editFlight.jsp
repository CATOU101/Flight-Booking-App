<%@ page import="model.Flight" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
        return;
    }
    Flight flight = (Flight) request.getAttribute("flight");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Flight</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-slate-50 text-slate-800 flex flex-col min-h-screen">
<nav class="bg-slate-900 border-b border-slate-800 mb-8">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16 items-center">
            <div class="flex-shrink-0">
                <a href="${pageContext.request.contextPath}/admin" class="text-white font-bold text-xl tracking-tight">Admin Dashboard</a>
            </div>
            <div class="flex space-x-4">
                <a href="${pageContext.request.contextPath}/admin?action=flights" class="text-slate-300 hover:text-white hover:bg-slate-800 px-3 py-2 rounded-md text-sm font-medium transition-colors">Back to Flights</a>
            </div>
        </div>
    </div>
</nav>

<div class="flex-grow flex items-center justify-center px-4 sm:px-6 lg:px-8 pb-12">
    <div class="max-w-2xl w-full bg-white rounded-xl shadow-lg border border-slate-200 overflow-hidden">
        <div class="bg-yellow-500 px-6 py-4 border-b border-yellow-600">
            <h3 class="text-xl font-bold text-white flex items-center gap-2">
                <svg class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                </svg>
                Update Flight #<%= flight.getFlightId() %>
            </h3>
        </div>
        <div class="p-8">
            <form action="${pageContext.request.contextPath}/admin" method="post" class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <input type="hidden" name="action" value="updateFlight">
                <input type="hidden" name="flightId" value="<%= flight.getFlightId() %>">
                
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Airline</label>
                    <input type="text" name="airline" value="<%= flight.getAirline() %>" required class="appearance-none block w-full px-4 py-2 border border-slate-300 rounded-md shadow-sm text-slate-900 focus:outline-none focus:ring-yellow-500 focus:border-yellow-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Price (Rs.)</label>
                    <input type="number" step="0.01" name="price" value="<%= flight.getPrice() %>" required class="appearance-none block w-full px-4 py-2 border border-slate-300 rounded-md shadow-sm text-slate-900 focus:outline-none focus:ring-yellow-500 focus:border-yellow-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Source</label>
                    <input type="text" name="source" value="<%= flight.getSource() %>" required class="appearance-none block w-full px-4 py-2 border border-slate-300 rounded-md shadow-sm text-slate-900 focus:outline-none focus:ring-yellow-500 focus:border-yellow-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Destination</label>
                    <input type="text" name="destination" value="<%= flight.getDestination() %>" required class="appearance-none block w-full px-4 py-2 border border-slate-300 rounded-md shadow-sm text-slate-900 focus:outline-none focus:ring-yellow-500 focus:border-yellow-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Departure Time</label>
                    <input type="datetime-local" name="departureTime" value="<%= flight.getDepartureTime().toLocalDateTime().toString().substring(0, 16) %>" required class="appearance-none block w-full px-4 py-2 border border-slate-300 rounded-md shadow-sm text-slate-900 focus:outline-none focus:ring-yellow-500 focus:border-yellow-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Arrival Time</label>
                    <input type="datetime-local" name="arrivalTime" value="<%= flight.getArrivalTime().toLocalDateTime().toString().substring(0, 16) %>" required class="appearance-none block w-full px-4 py-2 border border-slate-300 rounded-md shadow-sm text-slate-900 focus:outline-none focus:ring-yellow-500 focus:border-yellow-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Seats Available</label>
                    <input type="number" name="seatsAvailable" value="<%= flight.getSeatsAvailable() %>" required class="appearance-none block w-full px-4 py-2 border border-slate-300 rounded-md shadow-sm text-slate-900 focus:outline-none focus:ring-yellow-500 focus:border-yellow-500 sm:text-sm">
                </div>
                
                <div class="col-span-1 md:col-span-2 pt-4 flex gap-4">
                    <button type="submit" class="w-full flex justify-center py-2.5 px-4 border border-transparent rounded-md shadow-sm text-sm font-bold text-white bg-yellow-500 hover:bg-yellow-600 focus:outline-none transition-colors">
                        Save Changes
                    </button>
                    <a href="${pageContext.request.contextPath}/admin?action=flights" class="w-full flex justify-center py-2.5 px-4 border border-slate-300 rounded-md shadow-sm text-sm font-bold text-slate-700 bg-white hover:bg-slate-50 focus:outline-none transition-colors">
                        Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
