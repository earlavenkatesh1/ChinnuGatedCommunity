package com.chinnu.servlets;

import java.io.IOException;
import java.util.List;

import com.chinnu.dao.ComplaintDAO;
import com.chinnu.dao.ResidentDAO;
import com.chinnu.entity.Complaint;
import com.chinnu.entity.Resident;
import com.chinnu.enums.ComplaintStatus;
import com.chinnu.enums.ResidentRole;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    private ComplaintDAO complaintDAO;
    private ResidentDAO residentDAO;

    @Override
    public void init() {
        complaintDAO = new ComplaintDAO();
        residentDAO = new ResidentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        Object role = session.getAttribute("role");

        if (!ResidentRole.OWNER.equals(role)
                && !ResidentRole.SUPER_ADMIN.equals(role)) {

            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        // Get all residents and complaints
        List<Resident> residents = residentDAO.getAllResidents();
        List<Complaint> complaints = complaintDAO.getAllComplaints();

        // Calculate complaint counts
        int totalComplaints = complaints.size();
        int pendingComplaints = 0;
        int inProgressComplaints = 0;
        int resolvedComplaints = 0;

        for (Complaint complaint : complaints) {

            if (complaint.getStatus() == ComplaintStatus.PENDING) {
                pendingComplaints++;
            } else if (complaint.getStatus() == ComplaintStatus.IN_PROGRESS) {
                inProgressComplaints++;
            } else if (complaint.getStatus() == ComplaintStatus.RESOLVED) {
                resolvedComplaints++;
            }
        }

        // Get latest three complaints
        List<Complaint> recentComplaints =
                complaints.subList(0, Math.min(3, complaints.size()));

        // Send data to JSP
        req.setAttribute("totalResidents", residents.size());
        req.setAttribute("totalComplaints", totalComplaints);
        req.setAttribute("pendingComplaints", pendingComplaints);
        req.setAttribute("inProgressComplaints", inProgressComplaints);
        req.setAttribute("resolvedComplaints", resolvedComplaints);
        req.setAttribute("recentComplaints", recentComplaints);

        // Forward according to role
        if (ResidentRole.SUPER_ADMIN.equals(role)) {
            req.getRequestDispatcher("/superadmin/dashboard.jsp")
                    .forward(req, resp);
        } else {
            req.getRequestDispatcher("/owner/dashboard.jsp")
                    .forward(req, resp);
        }
    }
}