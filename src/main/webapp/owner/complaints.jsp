
<%@page import="com.chinnu.enums.ComplaintStatus"%>
<%@ page import="java.util.List"%>
<%@ page import="com.chinnu.entity.Complaint"%>
<%@ page import="com.chinnu.enums.ResidentRole"%>

<%
    Object role = session.getAttribute("role");

    if (!ResidentRole.OWNER.equals(role) &&
        !ResidentRole.SUPER_ADMIN.equals(role)) {

        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    List<Complaint> complaints =
        (List<Complaint>) request.getAttribute("complaints");

    if (complaints == null) {
        response.sendRedirect(request.getContextPath() + "/owner/complaints");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Complaints</title>

<style>
body {
	margin: 0;
	padding: 30px;
	font-family: Arial, sans-serif;
	background: #f4f6f9;
	color: #1e293b;
}

.container {
	max-width: 1200px;
	margin: auto;
}

.header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	margin-bottom: 25px;
}

.header h2 {
	margin: 0;
}

.count {
	color: #64748b;
	margin-top: 8px;
}

.back {
	text-decoration: none;
	color: white;
	background: #1e40af;
	padding: 11px 18px;
	border-radius: 6px;
}

.complaint-card {
	background: white;
	padding: 22px;
	margin-bottom: 20px;
	border-radius: 9px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
}

.top {
	display: flex;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 10px;
}

.top h3 {
	margin: 0;
}

.resident-info {
	background: #f8fafc;
	padding: 12px;
	border-radius: 6px;
	margin-top: 18px;
	line-height: 1.8;
}

.description {
	line-height: 1.6;
	margin: 18px 0;
}

.status {
	padding: 7px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: bold;
}

.PENDING {
	background: #fef3c7;
	color: #92400e;
}

.IN_PROGRESS {
	background: #dbeafe;
	color: #1e40af;
}

.RESOLVED {
	background: #dcfce7;
	color: #166534;
}

.CANCELLED {
	background: #fee2e2;
	color: #991b1b;
}

.date {
	color: #64748b;
	font-size: 13px;
}

.empty {
	background: white;
	padding: 40px;
	text-align: center;
	border-radius: 9px;
}
</style>
</head>

<body>

	<div class="container">

		<div class="header">
			<div>
				<h2>Resident Complaints</h2>
				<p class="count">
					Total complaints:
					<%= complaints.size() %>
				</p>
			</div>

			<%
    String dashboardUrl;

    if (ResidentRole.SUPER_ADMIN.equals(role)) {
        dashboardUrl = request.getContextPath() + "/superadmin/dashboard.jsp";
    } else {
        dashboardUrl = request.getContextPath() + "/owner/dashboard.jsp";
    }
%>

			<a class="back" href="<%= dashboardUrl %>"> Back to Dashboard </a>
		</div>

		<% if (complaints.isEmpty()) { %>

		<div class="empty">
			<h3>No Complaints Found</h3>
			<p>Residents haven't submitted any complaints yet.</p>
		</div>

		<% } else { %>

		<% for (Complaint complaint : complaints) { %>

		<div class="complaint-card">

			<div class="top">
				<h3><%= complaint.getTitle() %></h3>

				<span class="status <%= complaint.getStatus() %>"> <%= complaint.getStatus() %>
				</span>
			</div>

			<div class="resident-info">
				<strong>Resident:</strong>
				<%= complaint.getResident().getFullName() %>
				<br> <strong>Flat Number:</strong>
				<%= complaint.getResident().getFlatNumber() %>
				<br> <strong>Category:</strong>
				<%= complaint.getCategory() %>
			</div>

			<div class="description">
				<strong>Description:</strong><br>
				<%= complaint.getDescription() %>
			</div>
			<form action="<%= request.getContextPath() %>/updateComplaintStatus"
				method="post">

				<input type="hidden" name="complaintId"
					value="<%= complaint.getComplaintId() %>"> <label>Update
					Status:</label> <select name="status" required>
					<option value="PENDING"
						<%= complaint.getStatus() == ComplaintStatus.PENDING ? "selected" : "" %>>
						Pending</option>

					<option value="IN_PROGRESS"
						<%= complaint.getStatus() == ComplaintStatus.IN_PROGRESS ? "selected" : "" %>>
						In Progress</option>

					<option value="RESOLVED"
						<%= complaint.getStatus() == ComplaintStatus.RESOLVED ? "selected" : "" %>>
						Resolved</option>

					<option value="CANCELLED"
						<%= complaint.getStatus() == ComplaintStatus.CANCELLED ? "selected" : "" %>>
						Cancelled</option>
				</select>

				<button type="submit">Update Status</button>

			</form>

			<p class="date">
				Submitted on:
				<%= complaint.getCreatedAt() %>
			</p>

			<% if (complaint.getResolutionRemarks() != null &&
                       !complaint.getResolutionRemarks().trim().isEmpty()) { %>

			<p>
				<strong>Resolution Remarks:</strong>
				<%= complaint.getResolutionRemarks() %>
			</p>

			<% } %>

		</div>

		<% } %>

		<% } %>

	</div>

</body>
</html>
