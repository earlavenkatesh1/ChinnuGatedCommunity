
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.chinnu.enums.ResidentRole" %>

<%
    // Check whether the user is logged in
    String fullName = (String) session.getAttribute("fullName");
    Object role = session.getAttribute("role");

    if (fullName == null || !ResidentRole.OWNER.equals(role)) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Owner Dashboard | Chinnu Gated Community</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f1f5f9;
            color: #1e293b;
        }

        .layout {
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

        .brand {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 40px;
            padding: 0 10px;
        }

        .brand span {
            display: block;
            font-size: 12px;
            color: #93c5fd;
            font-weight: 400;
            margin-top: 5px;
        }

        .menu-title {
            font-size: 11px;
            color: #94a3b8;
            margin: 10px 12px 15px;
            letter-spacing: 1px;
        }

        .nav-link {
            display: block;
            color: #cbd5e1;
            text-decoration: none;
            padding: 13px 14px;
            border-radius: 8px;
            margin-bottom: 8px;
            font-size: 14px;
            transition: 0.2s;
        }

        .nav-link:hover,
        .nav-link.active {
            background: #2563eb;
            color: white;
        }

        .logout {
            margin-top: auto;
            color: #fecaca;
        }

        /* Main content */

        .main-content {
            flex: 1;
            min-width: 0;
        }

        .topbar {
            background: white;
            padding: 20px 35px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
        }

        .topbar h2 {
            font-size: 20px;
        }

        .profile {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #dbeafe;
            color: #1d4ed8;
            display: flex;
            justify-content: center;
            align-items: center;
            font-weight: 700;
        }

        .profile-info p {
            font-size: 14px;
            font-weight: 600;
        }

        .profile-info span {
            font-size: 12px;
            color: #64748b;
        }

        .content {
            padding: 35px;
        }

        .welcome h1 {
            font-size: 26px;
            margin-bottom: 8px;
        }

        .welcome p {
            color: #64748b;
            font-size: 14px;
        }

        /* Statistics cards */

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 20px;
            margin-top: 30px;
        }

        .stat-card {
            background: white;
            padding: 23px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.04);
            border: 1px solid #e2e8f0;
        }

        .stat-icon {
            font-size: 25px;
            margin-bottom: 15px;
        }

        .stat-card h3 {
            font-size: 27px;
            margin-bottom: 5px;
        }

        .stat-card p {
            font-size: 13px;
            color: #64748b;
        }

        /* Recent activity */

        .section {
            background: white;
            padding: 25px;
            margin-top: 30px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .section-header h2 {
            font-size: 18px;
        }

        .section-header a {
            color: #2563eb;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
        }

        .empty-state {
            text-align: center;
            padding: 35px 10px;
            color: #64748b;
        }

        .empty-state div {
            font-size: 35px;
            margin-bottom: 10px;
        }

        .empty-state p {
            font-size: 14px;
        }

        @media (max-width: 1000px) {
            .stats-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 650px) {
            .layout {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                padding: 15px;
            }

            .brand {
                margin-bottom: 15px;
            }

            .menu-title {
                display: none;
            }

            .nav-link {
                display: inline-block;
                margin: 4px;
                padding: 10px;
            }

            .logout {
                margin-top: 5px;
            }

            .topbar {
                padding: 15px;
            }

            .content {
                padding: 20px 15px;
            }

            .stats-grid {
                grid-template-columns: 1fr 1fr;
                gap: 10px;
            }

            .stat-card {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<div class="layout">

    <!-- Sidebar -->

    <aside class="sidebar">

        <div class="brand">
            🏡 Chinnu Community
            <span>Owner Administration</span>
        </div>

        <p class="menu-title">MAIN MENU</p>

        <a href="dashboard.jsp" class="nav-link active">
            📊 Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/owner/residents" class="nav-link">
            👥 Manage Residents
        </a>

        <a href="${pageContext.request.contextPath}/owner/complaints" class="nav-link">
            📋 Manage Complaints
        </a>

        <a href="${pageContext.request.contextPath}/logout"
           class="nav-link logout">
            ↪ Logout
        </a>
    

    </aside>


    <!-- Main content -->

    <main class="main-content">

        <header class="topbar">

            <h2>Owner Dashboard</h2>

            <div class="profile">

                <div class="avatar">
                    <%= fullName.substring(0, 1).toUpperCase() %>
                </div>

                <div class="profile-info">
                    <p><%= fullName %></p>
                    <span>OWNER</span>
                </div>

            </div>

        </header>


        <section class="content">

            <div class="welcome">
                <h1>Welcome back, <%= fullName %>! 👋</h1>
                <p>Here's what's happening in your community today.</p>
            </div>


            <!-- Dashboard statistics -->

            <div class="stats-grid">

                <div class="stat-card">
                    <div class="stat-icon">👥</div>
                    <h3>--</h3>
                    <p>Total Residents</p>
                </div>

                <div class="stat-card">
                    <div class="stat-icon">📋</div>
                    <h3>--</h3>
                    <p>Total Complaints</p>
                </div>

                <div class="stat-card">
                    <div class="stat-icon">⏳</div>
                    <h3>--</h3>
                    <p>Pending Complaints</p>
                </div>

                <div class="stat-card">
                    <div class="stat-icon">✅</div>
                    <h3>--</h3>
                    <p>Resolved Complaints</p>
                </div>

            </div>


            <!-- Recent complaints -->

            <div class="section">

                <div class="section-header">
                    <h2>Recent Complaints</h2>

                    <a href="complaints.jsp">
                        View All →
                    </a>
                </div>

                <div class="empty-state">
                    <div>📭</div>
                    <p>Recent complaints will appear here.</p>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>
