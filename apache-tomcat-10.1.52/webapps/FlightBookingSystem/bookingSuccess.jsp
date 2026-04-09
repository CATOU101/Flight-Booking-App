<%@ page import="model.Flight" %>
<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    Flight flight = (Flight) request.getAttribute("flight");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Success</title>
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

<div class="min-h-[60vh] flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8">
    <div class="max-w-xl w-full bg-white rounded-2xl shadow-xl overflow-hidden p-10 border border-slate-100 text-center">
        <div class="mx-auto flex items-center justify-center h-20 w-20 rounded-full bg-green-100 mb-6">
            <svg class="h-10 w-10 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
            </svg>
        </div>
        <h2 class="text-3xl font-extrabold text-slate-900 mb-2">Booking Confirmed</h2>
        <p class="text-lg text-slate-500 mb-8">Your ticket has been booked successfully.</p>
        
        <div class="bg-slate-50 rounded-xl p-6 border border-slate-200 text-left mb-8 space-y-3">
            <div class="flex justify-between border-b border-slate-200 pb-2">
                <span class="text-slate-500 font-medium">Flight</span>
                <span class="font-bold text-slate-900"><%= flight.getAirline() %> <span class="text-slate-500 font-normal">(#<%= flight.getFlightId() %>)</span></span>
            </div>
            <div class="flex justify-between border-b border-slate-200 pb-2 pt-2">
                <span class="text-slate-500 font-medium">Route</span>
                <span class="font-bold text-slate-900"><%= flight.getSource() %> &rarr; <%= flight.getDestination() %></span>
            </div>
            <div class="flex justify-between pt-2">
                <span class="text-slate-500 font-medium">Seats Booked</span>
                <span class="font-bold text-blue-600"><%= request.getAttribute("seats") %></span>
            </div>
        </div>
        
        <a href="${pageContext.request.contextPath}/booking?action=history" class="inline-flex justify-center py-3 px-6 border border-transparent rounded-lg shadow-sm text-base font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none transition-colors w-full">
            View Booking History
        </a>
    </div>
</div>
</body>
</html>
