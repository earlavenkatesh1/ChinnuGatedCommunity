
<%@ page import="com.chinnu.enums.ResidentRole" %>
<%
    // Check whether the resident is logged in
    String fullName = (String) session.getAttribute("fullName");
    Object role = session.getAttribute("role");

    if (fullName == null || !ResidentRole.RESIDENT.equals(role)) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resident Dashboard | ChinnuGatedCommunity</title>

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

        /* Sidebar */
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

        /* Main content */
        .main {
            flex: 1;
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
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

        .welcome {
            margin-bottom: 25px;
        }

        .welcome h1 {
            font-size: 27px;
            margin-bottom: 8px;
        }

        .welcome p {
            color: #777;
        }

        /* Statistics */
        .stats {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            padding: 23px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .card h3 {
            color: #777;
            font-size: 14px;
            margin-bottom: 15px;
        }

        .card h1 {
            font-size: 30px;
        }

        .total h1 { color: #2563eb; }
        .pending h1 { color: #d97706; }
        .progress h1 { color: #6366f1; }
        .resolved h1 { color: #16a34a; }

        /* Quick actions */
        .section {
            background: white;
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .section h2 {
            font-size: 19px;
            margin-bottom: 20px;
        }

        .actions {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .action-btn {
            display: inline-block;
            background: #2563eb;
            color: white;
            text-decoration: none;
            padding: 13px 20px;
            border-radius: 7px;
            transition: 0.3s;
        }

        .action-btn:hover {
            background: #1d4ed8;
        }

        .secondary-btn {
            background: #e5e7eb;
            color: #333;
        }

        .secondary-btn:hover {
            background: #d1d5db;
        }

        .empty-message {
            color: #888;
            text-align: center;
            padding: 25px;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .stats {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 600px) {
            .container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
            }

            .stats {
                grid-template-columns: 1fr;
            }

            .main {
                padding: 18px;
            }

            .topbar {
                gap: 15px;
                flex-wrap: wrap;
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
            <a href="dashboard.jsp" class="active">Dashboard</a>

            <a href="submit-complaint.jsp">
                Submit Complaint
            </a>

            <a href="complaint-history.jsp">
                My Complaints
            </a>
        </nav>

        <div class="logout">
            <a href="${pageContext.request.contextPath}/logout" class="nav-link logout">
            	Logout
        	</a>
        </div>

    </aside>


    <!-- Main Content -->
    <main class="main">

        <div class="topbar">
            <h2>Resident Dashboard</h2>

            <div class="profile">
                Resident: <strong><%= fullName %></strong>
            </div>
        </div>


        <!-- Welcome -->
        <div class="welcome">
            <h1>Welcome, <%= fullName %>!</h1>
            <p>Here's an overview of your community activity.</p>
        </div>


        <!-- Complaint Statistics -->
        <div class="stats">

            <div class="card total">
                <h3>Total Complaints</h3>
                <h1>--</h1>
            </div>

            <div class="card pending">
                <h3>Pending</h3>
                <h1>--</h1>
            </div>

            <div class="card progress">
                <h3>In Progress</h3>
                <h1>--</h1>
            </div>

            <div class="card resolved">
                <h3>Resolved</h3>
                <h1>--</h1>
            </div>

        </div>


        <!-- Quick Actions -->
        <section class="section">

            <h2>Quick Actions</h2>

            <div class="actions">

                <a href="submit-complaint.jsp" class="action-btn">
                    + Submit a Complaint
                </a>

                <a  href="${pageContext.request.contextPath}/complaintHistory"
                   class="action-btn secondary-btn">
                    View Complaint History
                </a>

            </div>

        </section>


        <!-- Recent Complaints -->
        <section class="section">

            <h2>Recent Complaints</h2>

            <p class="empty-message">
                Your recent complaints will appear here.
            </p>

        </section>

    </main>

</div>

</body>
</html>
