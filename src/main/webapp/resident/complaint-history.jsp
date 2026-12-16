
<%@ page import="java.util.List" %>
<%@ page import="com.chinnu.entity.Complaint" %>
<%@ page import="com.chinnu.enums.ResidentRole" %>
<%@ page import="com.chinnu.enums.ComplaintStatus" %>

<%
    String fullName = (String) session.getAttribute("fullName");
    Object role = session.getAttribute("role");

    if (fullName == null || !ResidentRole.RESIDENT.equals(role)) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    List<Complaint> complaints =
        (List<Complaint>) request.getAttribute("complaints");

    if (complaints == null) {
        response.sendRedirect(request.getContextPath() + "/complaintHistory");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Complaint History</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            color: #1e293b;
        }

        .container {
            max-width: 1100px;
            margin: 40px auto;
            padding: 25px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 25px;
        }

        h2 {
            margin: 0;
        }

        .submit-btn {
            background: #1e40af;
            color: white;
            padding: 11px 18px;
            border-radius: 6px;
            text-decoration: none;
        }

        .complaint-card {
            background: white;
            padding: 22px;
            margin-bottom: 18px;
            border-radius: 9px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
        }

        .category {
            color: #64748b;
            font-size: 13px;
            margin-top: 6px;
        }

        .description {
            line-height: 1.6;
            margin: 18px 0;
        }

        .date {
            color: #64748b;
            font-size: 13px;
        }

        .status {
            padding: 6px 12px;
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

        .empty {
            background: white;
            padding: 40px;
            text-align: center;
            border-radius: 9px;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            color: #1e40af;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">
        <div>
            <h2>My Complaint History</h2>
            <p>Welcome, <%= fullName %></p>
        </div>

        <a class="submit-btn"
           href="<%= request.getContextPath() %>/resident/submit-complaint.jsp">
            + Submit Complaint
        </a>
    </div>

    <% if (complaints.isEmpty()) { %>

        <div class="empty">
            <h3>No Complaints Found</h3>
            <p>You haven't submitted any complaints yet.</p>
        </div>

    <% } else { %>

        <% for (Complaint complaint : complaints) { %>

            <div class="complaint-card">

                <div class="card-header">
                    <div>
                        <h3><%= complaint.getTitle() %></h3>

                        <div class="category">
                            Category: <%= complaint.getCategory() %>
                        </div>
                    </div>

                    <span class="status <%= complaint.getStatus() %>">
                        <%= complaint.getStatus() %>
                    </span>
                </div>

                <div class="description">
                    <%= complaint.getDescription() %>
                </div>

                <div class="date">
                    Submitted on: <%= complaint.getCreatedAt() %>
                </div>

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

    <a class="back"
       href="<%= request.getContextPath() %>/resident/dashboard.jsp">
        Back to Dashboard
    </a>

</div>

</body>
</html>
