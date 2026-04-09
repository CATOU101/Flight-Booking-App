<%@ page import="java.util.List" %>
<%@ page import="model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("adminEmail") == null) {
        response.sendRedirect(request.getContextPath() + "/adminLogin.jsp");
        return;
    }
    List<User> users = (List<User>) request.getAttribute("users");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registered Users</title>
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
            <h2 class="text-3xl font-bold text-slate-900">Registered Users</h2>
            <p class="text-slate-500 mt-1">A complete list of users registered on the platform.</p>
        </div>
    </div>

    <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden">
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-slate-200">
                <thead class="bg-slate-800 text-white">
                <tr>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">User ID</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Name</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Email Address</th>
                    <th scope="col" class="px-6 py-4 text-left text-xs font-semibold uppercase tracking-wider">Phone Number</th>
                </tr>
                </thead>
                <tbody class="bg-white divide-y divide-slate-200">
                <% if (users != null && !users.isEmpty()) {
                       for (User item : users) { %>
                <tr class="hover:bg-slate-50 transition-colors">
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-500 font-medium">#<%= item.getId() %></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-900 font-bold flex items-center gap-3">
                        <div class="h-8 w-8 rounded-full bg-blue-100 text-blue-600 flex items-center justify-center font-bold font-mono">
                            <%= item.getName().substring(0, 1).toUpperCase() %>
                        </div>
                        <%= item.getName() %>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><a href="mailto:<%= item.getEmail() %>" class="text-blue-600 hover:underline"><%= item.getEmail() %></a></td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-slate-600"><%= item.getPhone() %></td>
                </tr>
                <%     }
                   } else { %>
                <tr><td colspan="4" class="px-6 py-10 text-center text-slate-500 text-sm italic">No registered users found in the system.</td></tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
