
<%@ page import="com.chinnu.enums.ResidentRole" %>
<%@ page import="com.chinnu.enums.ComplaintCategory" %>

<%
    String fullName = (String) session.getAttribute("fullName");
    Object role = session.getAttribute("role");

    if (fullName == null || !ResidentRole.RESIDENT.equals(role)) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Submit Complaint</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f9;
        }

        .container {
            max-width: 650px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.08);
        }

        h2 {
            color: #1e293b;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #334155;
        }

        input, textarea, select {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }

        textarea {
            resize: vertical;
            min-height: 120px;
        }

        button {
            background: #1e40af;
            color: white;
            padding: 12px 22px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
        }

        button:hover {
            background: #1d4ed8;
        }

        .back {
            display: inline-block;
            margin-top: 20px;
            color: #1e40af;
            text-decoration: none;
        }

        .error {
            color: #dc2626;
            margin-bottom: 15px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Submit a Complaint</h2>

    <%
        String error = request.getParameter("error");

        if ("empty".equals(error)) {
    %>
        <p class="error">Please fill in all fields.</p>
    <%
        } else if ("invalid".equals(error)) {
    %>
        <p class="error">Invalid complaint category.</p>
    <%
        } else if ("failed".equals(error)) {
    %>
        <p class="error">Unable to submit complaint. Please try again.</p>
    <%
        }
    %>

    <form action="<%= request.getContextPath() %>/submitComplaint"
          method="post">

        <label for="title">Complaint Title</label>
        <input type="text" id="title" name="title"
               placeholder="Enter complaint title" required>

        <label for="category">Complaint Category</label>
        <select id="category" name="category" required>
            <option value="">Select Category</option>

            <option value="WATER_SUPPLY">Water Supply</option>
            <option value="ELECTRICITY">Electricity</option>
            <option value="MAINTENANCE">Maintenance</option>
            <option value="CLEANLINESS">Cleanliness</option>
            <option value="OTHER">Other</option>
        </select>

        <label for="description">Description</label>
        <textarea id="description" name="description"
                  placeholder="Explain your complaint..." required></textarea>

        <button type="submit">Submit Complaint</button>

    </form>

    <a class="back"
       href="<%= request.getContextPath() %>/resident/dashboard.jsp">
       Back to Dashboard
    </a>

</div>

</body>
</html>
