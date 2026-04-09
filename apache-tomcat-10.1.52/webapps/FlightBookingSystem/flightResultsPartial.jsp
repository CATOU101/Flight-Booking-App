<%@ page import="java.util.List" %>
<%@ page import="model.Flight" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    List<Flight> flights = (List<Flight>) request.getAttribute("flights");
%>
<div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden mt-6 animate-fade-in-up">
    <div class="px-6 py-4 border-b border-slate-200 bg-slate-50 flex justify-between items-center">
        <h3 class="text-lg font-bold text-slate-900">Search Results</h3>
        <% if (request.getAttribute("source") != null) { %>
        <span class="text-sm font-medium text-slate-500 bg-white px-3 py-1 rounded-full border border-slate-200">
            <%= request.getAttribute("source") %> &rarr; <%= request.getAttribute("destination") %> (<%= request.getAttribute("travelDate") %>)
        </span>
        <% } %>
    </div>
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
<style>
    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }
    .animate-fade-in-up {
        animation: fadeInUp 0.4s ease-out forwards;
    }
</style>
