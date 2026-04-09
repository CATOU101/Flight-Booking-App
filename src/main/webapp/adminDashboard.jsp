<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-gray-50 text-slate-800">
<nav class="bg-slate-900 border-b border-slate-800">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16 items-center">
            <div class="flex-shrink-0">
                <a href="${pageContext.request.contextPath}/admin" class="text-white font-bold text-xl tracking-tight">Admin Dashboard</a>
            </div>
            <div class="flex space-x-4">
                <a href="${pageContext.request.contextPath}/admin?action=logout" class="bg-red-600 hover:bg-red-700 text-white px-3 py-2 rounded-md text-sm font-medium transition-colors">Logout</a>
            </div>
        </div>
    </div>
</nav>

<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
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

    <div class="bg-slate-800 rounded-2xl shadow-lg p-8 mb-8 text-white bg-gradient-to-r from-slate-900 to-slate-800 border border-slate-700">
        <h1 class="text-4xl font-extrabold mb-2 tracking-tight">Administration Panel</h1>
        <p class="text-slate-300 text-lg">Manage flights, inspect bookings, and review registered users.</p>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden hover:shadow-md transition-shadow">
            <div class="p-6 h-full flex flex-col justify-between">
                <div>
                    <h5 class="text-xl font-bold text-slate-900 mb-2">Flight Management</h5>
                    <p class="text-slate-500 mb-6">Add, update, and remove flights from the system seamlessly.</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin?action=flights" class="w-full inline-flex justify-center items-center px-4 py-2 bg-blue-600 border border-transparent rounded-lg shadow-sm text-sm font-medium text-white hover:bg-blue-700 focus:outline-none transition-colors">Manage Flights</a>
            </div>
        </div>
        <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden hover:shadow-md transition-shadow">
            <div class="p-6 h-full flex flex-col justify-between">
                <div>
                    <h5 class="text-xl font-bold text-slate-900 mb-2">Bookings</h5>
                    <p class="text-slate-500 mb-6">View all bookings placed by users across the entire system.</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin?action=bookings" class="w-full inline-flex justify-center items-center px-4 py-2 border border-slate-800 rounded-lg shadow-sm text-sm font-medium text-slate-800 bg-white hover:bg-slate-50 focus:outline-none transition-colors">View Bookings</a>
            </div>
        </div>
        <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden hover:shadow-md transition-shadow">
            <div class="p-6 h-full flex flex-col justify-between">
                <div>
                    <h5 class="text-xl font-bold text-slate-900 mb-2">Users</h5>
                    <p class="text-slate-500 mb-6">Inspect all registered accounts and user activity logs.</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin?action=users" class="w-full inline-flex justify-center items-center px-4 py-2 border border-slate-300 rounded-lg shadow-sm text-sm font-medium text-slate-700 bg-white hover:bg-slate-50 focus:outline-none transition-colors">View Users</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
