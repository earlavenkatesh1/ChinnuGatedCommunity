
<%@ page import="com.chinnu.enums.ResidentRole"%>
<%@ page import="com.chinnu.enums.ComplaintStatus"%>
<%@ page import="com.chinnu.entity.Complaint"%>
<%@ page import="java.util.List"%>

<%
    // Check Super Admin login
    if (session == null ||
        !ResidentRole.SUPER_ADMIN.equals(session.getAttribute("role"))) {

        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");
%>

<%
    if (request.getAttribute("totalComplaints") == null) {
        response.sendRedirect(request.getContextPath() + "/adminDashboard");
        return;
    }

    Integer totalResidents = (Integer) request.getAttribute("totalResidents");
    Integer totalComplaints = (Integer) request.getAttribute("totalComplaints");
    Integer pendingComplaints = (Integer) request.getAttribute("pendingComplaints");
    Integer inProgressComplaints = (Integer) request.getAttribute("inProgressComplaints");
    Integer resolvedComplaints = (Integer) request.getAttribute("resolvedComplaints");

    List<Complaint> recentComplaints =
        (List<Complaint>) request.getAttribute("recentComplaints");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Super Admin Dashboard</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, sans-serif;
}

body {
	background: #f4f6fb;
	display: flex;
}

.sidebar {
	width: 250px;
	height: 100vh;
	background: #172554;
	color: white;
	padding: 25px 18px;
	position: fixed;
}

.sidebar h2 {
	margin-bottom: 35px;
	font-size: 21px;
}

.sidebar a {
	display: block;
	color: #dbeafe;
	text-decoration: none;
	padding: 14px;
	margin-bottom: 10px;
	border-radius: 7px;
}

.sidebar a:hover, .sidebar a.active {
	background: #2563eb;
	color: white;
}

.main {
	margin-left: 250px;
	padding: 35px;
	width: calc(100% - 250px);
}

.header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 30px;
}

.header h1 {
	color: #172554;
	font-size: 27px;
}

.header p {
	color: #64748b;
	margin-top: 8px;
}

.admin-badge {
	background: #dbeafe;
	color: #1d4ed8;
	padding: 9px 15px;
	border-radius: 20px;
	font-weight: bold;
}

.welcome {
	background: white;
	padding: 25px;
	border-radius: 12px;
	margin-bottom: 25px;
	box-shadow: 0 2px 8px #0000000d;
}

.welcome h2 {
	color: #172554;
	margin-bottom: 10px;
}

.welcome p {
	color: #64748b;
	line-height: 1.6;
}

.section-title {
	color: #172554;
	margin-bottom: 18px;
}

.cards {
	display: grid;
	grid-template-columns: repeat(2, minmax(220px, 1fr));
	gap: 20px;
}

.card {
	background: white;
	padding: 25px;
	border-radius: 12px;
	box-shadow: 0 2px 8px #0000000d;
}

.card h3 {
	color: #172554;
	margin-bottom: 12px;
}

.card p {
	color: #64748b;
	line-height: 1.5;
	margin-bottom: 20px;
}

.card a {
	display: inline-block;
	background: #2563eb;
	color: white;
	padding: 10px 16px;
	border-radius: 6px;
	text-decoration: none;
}

.card a:hover {
	background: #1d4ed8;
}

.footer {
	margin-top: 35px;
	color: #94a3b8;
	font-size: 13px;
}

@media ( max-width : 750px) {
	.sidebar {
		width: 190px;
	}
	.main {
		margin-left: 190px;
		width: calc(100% - 190px);
		padding: 20px;
	}
	.cards {
		grid-template-columns: 1fr;
	}
}
</style>
</head>

<body>

	<div class="sidebar">

		<h2>Community Admin</h2>

		<a href="<%= request.getContextPath() %>/adminDashboard"
			class="active">Dashboard</a> <a
			href="<%= request.getContextPath() %>/owner/residents"> Manage
			Residents </a> <a href="<%= request.getContextPath() %>/owner/complaints">
			Manage Complaints </a> <a href="<%= request.getContextPath() %>/logout">
			Logout </a>

	</div>

	<div class="main">

		<div class="header">

			<div>
				<h1>Super Admin Dashboard</h1>
				<p>Manage your gated community</p>
			</div>

			<span class="admin-badge">SUPER ADMIN</span>

		</div>

		<div class="welcome">

			<h2>
				Welcome,
				<%= fullName %>!
			</h2>

			<p>You have Super Admin privileges. You can manage residents,
				control owner permissions and monitor community complaints.</p>

		</div>

		<h2 class="section-title">Community Overview</h2>

		<div class="cards">

			<div class="card">
				<h3>Total Residents</h3>
				<h2><%= totalResidents %></h2>
			</div>

			<div class="card">
				<h3>Total Complaints</h3>
				<h2><%= totalComplaints %></h2>
			</div>

			<div class="card">
				<h3>Pending Complaints</h3>
				<h2><%= pendingComplaints %></h2>
			</div>

			<div class="card">
				<h3>In Progress Complaints</h3>
				<h2><%= inProgressComplaints %></h2>
			</div>

			<div class="card">
				<h3>Resolved Complaints</h3>
				<h2><%= resolvedComplaints %></h2>
			</div>

		</div>

		<h2 class="section-title">Administration</h2>

		<div class="cards">

			<div class="card">

				<h3>Manage Residents</h3>

				<p>View all registered residents and manage their roles. Promote
					residents to owners or remove existing owner permissions.</p>

				<a href="<%= request.getContextPath() %>/owner/residents">
					Manage Residents </a>

			</div>

			<div class="card">

				<h3>Manage Complaints</h3>

				<p>View community complaints and monitor their current status.</p>

				<a href="<%= request.getContextPath() %>/owner/complaints"> View
					Complaints </a>

			</div>

		</div>

		<div class="welcome" style="margin-top: 25px;">

			<h2>Recent Community Complaints</h2>

			<%
        if (recentComplaints == null || recentComplaints.isEmpty()) {
    %>

			<p>No complaints have been submitted yet.</p>

			<%
        } else {
            for (Complaint complaint : recentComplaints) {
    %>

			<div class="card" style="margin-top: 15px;">

				<h3><%= complaint.getTitle() %></h3>

				<p>
					Resident:
					<%= complaint.getResident().getFullName() %>
				</p>

				<p>
					Flat:
					<%= complaint.getResident().getFlatNumber() %>
				</p>

				<p>
					Category:
					<%= complaint.getCategory() %>
				</p>

				<p>
					Status:
					<%= complaint.getStatus() %>
				</p>

			</div>

			<%
            }
        }
    %>

			<a href="<%= request.getContextPath() %>/owner/complaints"> View
				All Complaints </a>

		</div>

		<div class="footer">Chinnu Gated Community Management System</div>

	</div>

</body>
</html>
