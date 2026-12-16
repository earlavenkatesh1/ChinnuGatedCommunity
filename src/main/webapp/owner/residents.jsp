
<%@ page import="java.util.List" %>
<%@ page import="com.chinnu.entity.Resident" %>
<%@ page import="com.chinnu.enums.ResidentRole" %>

<%
    String fullName = (String) session.getAttribute("fullName");
    Object role = session.getAttribute("role");

    // Allow only OWNER and SUPER_ADMIN
    if (fullName == null ||
        (!ResidentRole.OWNER.equals(role) &&
         !ResidentRole.SUPER_ADMIN.equals(role))) {

        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    boolean isSuperAdmin = ResidentRole.SUPER_ADMIN.equals(role);

    List<Resident> residents =
        (List<Resident>) request.getAttribute("residents");

    int totalResidents = (residents == null) ? 0 : residents.size();
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Manage Residents | ChinnuGatedCommunity</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f6f9;
            color: #333;
        }

        .container {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 250px;
            background: #172554;
            color: white;
            padding: 25px 18px;
            display: flex;
            flex-direction: column;
        }

        .logo {
            font-size: 21px;
            font-weight: bold;
            margin-bottom: 40px;
            padding-left: 8px;
        }

        .menu a {
            display: block;
            color: #dbeafe;
            text-decoration: none;
            padding: 14px 12px;
            margin-bottom: 8px;
            border-radius: 7px;
            transition: 0.3s;
        }

        .menu a:hover,
        .menu a.active {
            background: #2563eb;
            color: white;
        }

        .logout {
            margin-top: auto;
        }

        .logout a {
            display: block;
            color: #fecaca;
            text-decoration: none;
            padding: 14px 12px;
            border-radius: 7px;
        }

        .logout a:hover {
            background: #991b1b;
            color: white;
        }

        .main {
            flex: 1;
            padding: 30px;
            min-width: 0;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            gap: 15px;
        }

        .topbar h2 {
            font-size: 25px;
        }

        .profile {
            background: white;
            padding: 12px 18px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }

        .admin-badge {
            color: #1d4ed8;
            font-weight: bold;
        }

        .page-heading {
            margin-bottom: 25px;
        }

        .page-heading h1 {
            font-size: 27px;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #777;
        }

        .summary {
            background: white;
            padding: 22px;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .summary h3 {
            color: #777;
            font-size: 14px;
            margin-bottom: 10px;
        }

        .summary h1 {
            color: #2563eb;
            font-size: 30px;
        }

        .table-section {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            gap: 15px;
        }

        .table-header h2 {
            font-size: 19px;
        }

        .search-box {
            padding: 10px 13px;
            border: 1px solid #ddd;
            border-radius: 6px;
            outline: none;
            width: 240px;
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        th, td {
            padding: 15px 12px;
            text-align: left;
            border-bottom: 1px solid #eee;
            font-size: 14px;
        }

        th {
            background: #f8fafc;
            color: #555;
            font-weight: 600;
        }

        .role {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .resident-role {
            background: #dbeafe;
            color: #1d4ed8;
        }

        .owner-role {
            background: #dcfce7;
            color: #15803d;
        }

        .superadmin-role {
            background: #ede9fe;
            color: #6d28d9;
        }

        .action-form {
            display: inline-block;
        }

        button {
            padding: 9px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            color: white;
            font-weight: bold;
        }

        .make-owner {
            background: #15803d;
        }

        .make-owner:hover {
            background: #166534;
        }

        .remove-owner {
            background: #dc2626;
        }

        .remove-owner:hover {
            background: #b91c1c;
        }

        .protected {
            color: #6d28d9;
            font-size: 12px;
            font-weight: bold;
        }

        .no-permission {
            color: #999;
            font-size: 12px;
        }

        .empty-message {
            text-align: center;
            padding: 30px;
            color: #888;
        }

        @media (max-width: 750px) {
            .container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
            }

            .main {
                padding: 18px;
            }

            .topbar,
            .table-header {
                flex-wrap: wrap;
            }

            .search-box {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <!-- Sidebar -->
    <aside class="sidebar">

        <div class="logo">
            ChinnuGatedCommunity
        </div>

        <nav class="menu">

            <% if (isSuperAdmin) { %>

                <a href="<%= request.getContextPath() %>/superadmin/dashboard.jsp">
                    Dashboard
                </a>

            <% } else { %>

                <a href="<%= request.getContextPath() %>/owner/dashboard.jsp">
                    Dashboard
                </a>

            <% } %>

            <a href="<%= request.getContextPath() %>/owner/residents"
               class="active">
                Residents
            </a>

            <a href="<%= request.getContextPath() %>/owner/complaints">
                Complaints
            </a>

        </nav>

        <div class="logout">
            <a href="<%= request.getContextPath() %>/index.jsp">
                Logout
            </a>
        </div>

    </aside>

    <!-- Main Content -->
    <main class="main">

        <div class="topbar">

            <h2>Manage Residents</h2>

            <div class="profile">

                <% if (isSuperAdmin) { %>
                    <span class="admin-badge">SUPER ADMIN</span>
                <% } else { %>
                    OWNER
                <% } %>

                : <strong><%= fullName %></strong>

            </div>

        </div>

        <div class="page-heading">

            <h1>Residents</h1>

            <p>View and manage registered community residents.</p>

        </div>

        <!-- Summary -->
        <div class="summary">

            <h3>Total Registered Residents</h3>

            <h1><%= totalResidents %></h1>

        </div>

        <!-- Residents Table -->
        <section class="table-section">

            <div class="table-header">

                <h2>All Residents</h2>

                <input type="text"
                       id="searchInput"
                       class="search-box"
                       placeholder="Search residents..."
                       onkeyup="searchResidents()">

            </div>

            <div class="table-wrapper">

                <table id="residentsTable">

                    <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Full Name</th>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Flat Number</th>
                            <th>Phone Number</th>
                            <th>Role</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        if (residents != null && !residents.isEmpty()) {

                            int count = 1;

                            for (Resident resident : residents) {
                    %>

                        <tr>

                            <td><%= count++ %></td>

                            <td><%= resident.getFullName() %></td>

                            <td><%= resident.getUsername() %></td>

                            <td><%= resident.getEmail() %></td>

                            <td><%= resident.getFlatNumber() %></td>

                            <td><%= resident.getPhoneNumber() %></td>

                            <td>

                                <span class="role <%= 
                                    resident.getRole() == ResidentRole.SUPER_ADMIN
                                        ? "superadmin-role"
                                        : resident.getRole() == ResidentRole.OWNER
                                            ? "owner-role"
                                            : "resident-role"
                                %>">

                                    <%= resident.getRole() %>

                                </span>

                            </td>

                            <td>

                                <% if (isSuperAdmin) { %>

                                    <% if (resident.getRole() == ResidentRole.RESIDENT) { %>

                                        <form class="action-form"
                                              action="<%= request.getContextPath() %>/makeOwner"
                                              method="post">

                                            <input type="hidden"
                                                   name="emailToPromot"
                                                   value="<%= resident.getEmail() %>">

                                            <button type="submit" class="make-owner">
                                                Make Owner
                                            </button>

                                        </form>

                                    <% } else if (resident.getRole() == ResidentRole.OWNER) { %>

                                        <form class="action-form"
                                              action="<%= request.getContextPath() %>/removeOwner"
                                              method="post"
                                              onsubmit="return confirm('Are you sure you want to remove Owner permission?');">

                                            <input type="hidden"
                                                   name="emailToRemove"
                                                   value="<%= resident.getEmail() %>">

                                            <button type="submit" class="remove-owner">
                                                Remove Owner
                                            </button>

                                        </form>

                                    <% } else { %>

                                        <span class="protected">
                                            Protected Account
                                        </span>

                                    <% } %>

                                <% } else { %>

                                    <span class="no-permission">
                                        No Permission
                                    </span>

                                <% } %>

                            </td>

                        </tr>

                    <%
                            }

                        } else {
                    %>

                        <tr>
                            <td colspan="8" class="empty-message">
                                No residents found.
                            </td>
                        </tr>

                    <%
                        }
                    %>

                    </tbody>

                </table>

            </div>

        </section>

    </main>

</div>

<script>

    function searchResidents() {

        let input = document.getElementById("searchInput");
        let filter = input.value.toLowerCase();

        let table = document.getElementById("residentsTable");
        let rows = table.getElementsByTagName("tr");

        for (let i = 1; i < rows.length; i++) {

            let rowText = rows[i].innerText.toLowerCase();

            rows[i].style.display =
                rowText.includes(filter) ? "" : "none";
        }
    }

</script>

</body>
</html>
