<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login - Flight Booking System</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body class="bg-slate-100 text-slate-800">
<div class="min-h-screen flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8">
    <div class="max-w-md w-full bg-white rounded-xl shadow-xl overflow-hidden p-8 border border-slate-200">
        <div>
            <h2 class="text-center text-3xl font-extrabold text-slate-900 mb-6">Admin Login</h2>
        </div>
        <% if (request.getAttribute("errorMessage") != null) { %>
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-4" role="alert">
            <span class="block sm:inline"><%= request.getAttribute("errorMessage") %></span>
        </div>
        <% } %>
        <form action="${pageContext.request.contextPath}/admin" method="post" class="space-y-6">
            <input type="hidden" name="action" value="login">
            <div>
                <label class="block text-sm font-medium text-slate-700">Admin Email</label>
                <div class="mt-1">
                    <input type="email" name="email" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-slate-900 focus:border-slate-900 sm:text-sm">
                </div>
            </div>
            <div>
                <label class="block text-sm font-medium text-slate-700">Password</label>
                <div class="mt-1">
                    <input type="password" name="password" required class="appearance-none block w-full px-3 py-2 border border-slate-300 rounded-md shadow-sm placeholder-slate-400 focus:outline-none focus:ring-slate-900 focus:border-slate-900 sm:text-sm">
                </div>
            </div>
            <div>
                <button type="submit" class="w-full flex justify-center py-2 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-slate-900 hover:bg-slate-800 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-slate-900">
                    Login
                </button>
            </div>
        </form>
        <div class="mt-6 flex items-center justify-center">
            <a href="${pageContext.request.contextPath}/login" class="text-sm font-medium text-blue-600 hover:text-blue-500">Back to User Login</a>
        </div>
    </div>
</div>
</body>
</html>
