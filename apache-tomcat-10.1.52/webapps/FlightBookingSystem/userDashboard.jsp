<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-gray-50 text-slate-800">
<nav class="bg-slate-900 border-b border-slate-800">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16 items-center">
            <div class="flex-shrink-0">
                <a href="${pageContext.request.contextPath}/userDashboard.jsp" class="text-white font-bold text-xl tracking-tight">Flight Booking</a>
            </div>
            <div class="flex space-x-4">
                <a href="${pageContext.request.contextPath}/booking?action=history" class="text-white hover:bg-slate-800 px-3 py-2 rounded-md text-sm font-medium transition-colors">My Bookings</a>
                <a href="${pageContext.request.contextPath}/login?action=logout" class="bg-red-600 hover:bg-red-700 text-white px-3 py-2 rounded-md text-sm font-medium transition-colors">Logout</a>
            </div>
        </div>
    </div>
</nav>

<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <% String errorMessage = (String) session.getAttribute("errorMessage");
       if (errorMessage != null) { %>
    <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-6" role="alert">
        <span class="block sm:inline"><%= errorMessage %></span>
    </div>
    <% session.removeAttribute("errorMessage"); } %>

    <div class="bg-blue-600 rounded-2xl shadow-lg p-8 mb-8 text-white bg-gradient-to-r from-blue-700 to-blue-500">
        <h1 class="text-4xl font-extrabold mb-2 tracking-tight">Welcome, <%= user.getName() %></h1>
        <p class="text-blue-100 text-lg">Search for flights, book tickets, and review your travel history from one seamless place.</p>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden hover:shadow-md transition-shadow">
            <div class="p-6 h-full flex flex-col justify-between">
                <div>
                    <h5 class="text-xl font-bold text-slate-900 mb-2">Search Flights</h5>
                    <p class="text-slate-500 mb-6">Find flights by route and travel date dynamically.</p>
                </div>
                <a href="${pageContext.request.contextPath}/flights" class="w-full inline-flex justify-center items-center px-4 py-2 bg-blue-600 border border-transparent rounded-lg shadow-sm text-sm font-medium text-white hover:bg-blue-700 focus:outline-none transition-colors">Start Search</a>
            </div>
        </div>
        <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden hover:shadow-md transition-shadow">
            <div class="p-6 h-full flex flex-col justify-between">
                <div>
                    <h5 class="text-xl font-bold text-slate-900 mb-2">Available Flights</h5>
                    <p class="text-slate-500 mb-6">Browse all current flights added by the administration.</p>
                </div>
                <a href="${pageContext.request.contextPath}/flights?action=all" class="w-full inline-flex justify-center items-center px-4 py-2 border border-blue-600 rounded-lg shadow-sm text-sm font-medium text-blue-600 bg-white hover:bg-blue-50 focus:outline-none transition-colors">View Flights</a>
            </div>
        </div>
        <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden hover:shadow-md transition-shadow">
            <div class="p-6 h-full flex flex-col justify-between">
                <div>
                    <h5 class="text-xl font-bold text-slate-900 mb-2">Booking History</h5>
                    <p class="text-slate-500 mb-6">View your previous bookings and manage them.</p>
                </div>
                <a href="${pageContext.request.contextPath}/booking?action=history" class="w-full inline-flex justify-center items-center px-4 py-2 border border-slate-800 rounded-lg shadow-sm text-sm font-medium text-slate-800 bg-white hover:bg-slate-50 focus:outline-none transition-colors">Manage Bookings</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
