
package com.chinnu.servlets;

import java.io.IOException;
import java.util.List;

import com.chinnu.dao.ComplaintDAO;
import com.chinnu.entity.Complaint;
import com.chinnu.enums.ComplaintStatus;
import com.chinnu.enums.ResidentRole;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/residentDashboard")
public class ResidentDashboardServlet extends HttpServlet {

    private ComplaintDAO complaintDAO;

    @Override
    public void init() {
        complaintDAO = new ComplaintDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null ||
                !ResidentRole.RESIDENT.equals(session.getAttribute("role"))) {

            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        String email = (String) session.getAttribute("email");

        if (email == null) {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        List<Complaint> complaints = complaintDAO.getComplaintsByResident(email);

        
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

        
        List<Complaint> recentComplaints =
                complaints.subList(0, Math.min(3, complaints.size()));

        
        req.setAttribute("totalComplaints", totalComplaints);
        req.setAttribute("pendingComplaints", pendingComplaints);
        req.setAttribute("inProgressComplaints", inProgressComplaints);
        req.setAttribute("resolvedComplaints", resolvedComplaints);
        req.setAttribute("recentComplaints", recentComplaints);

        req.getRequestDispatcher("/resident/dashboard.jsp")
                .forward(req, resp);
    }
}
