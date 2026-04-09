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
    <title>Search Flights</title>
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
    <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden text-slate-800">
        <div class="bg-blue-600 px-6 py-4 border-b border-blue-700">
            <h2 class="text-xl font-bold text-white">Search Flights</h2>
        </div>
        <div class="p-6">
            <form id="searchForm" action="${pageContext.request.contextPath}/flights" method="post" class="grid grid-cols-1 md:grid-cols-4 gap-6 items-end">
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Source</label>
                    <input type="text" name="source" placeholder="Chennai" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Destination</label>
                    <input type="text" name="destination" placeholder="Delhi" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-700 mb-1">Travel Date</label>
                    <input type="date" name="travelDate" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm text-slate-700 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                </div>
                <div>
                    <button type="submit" id="searchBtn" class="w-full flex justify-center py-2 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 transition-colors">
                        Search Flights
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Results will be injected here via AJAX -->
    <div id="resultsContainer"></div>
</div>

<script>
    document.getElementById('searchForm').addEventListener('submit', function(e) {
        e.preventDefault(); // Prevent full page reload
        
        const form = e.target;
        const submitBtn = document.getElementById('searchBtn');
        const container = document.getElementById('resultsContainer');
        
        // Show loading state
        submitBtn.disabled = true;
        submitBtn.innerHTML = 'Searching...';
        container.innerHTML = '<div class="text-center py-10"><p class="text-slate-500 font-medium animate-pulse">Checking flight schedules...</p></div>';

        // Prepare raw form data natively
        const formData = new URLSearchParams(new FormData(form));

        fetch(form.action + '?ajax=true', {
            method: 'POST',
            body: formData,
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            }
        })
        .then(response => response.text())
        .then(html => {
            // Inject the raw HTML rendered natively by the Java JDBC backend!
            container.innerHTML = html;
        })
        .catch(err => {
            container.innerHTML = '<div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mt-6 text-center">Failed to fetch data. Ensure backend is running.</div>';
        })
        .finally(() => {
            submitBtn.disabled = false;
            submitBtn.innerHTML = 'Search Flights';
        });
    });
</script>
</body>
</html>
