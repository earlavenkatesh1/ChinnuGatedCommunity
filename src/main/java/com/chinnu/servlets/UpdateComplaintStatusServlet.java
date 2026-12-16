
package com.chinnu.servlets;

import java.io.IOException;

import com.chinnu.dao.ComplaintDAO;
import com.chinnu.enums.ComplaintStatus;
import com.chinnu.enums.ResidentRole;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateComplaintStatus")
public class UpdateComplaintStatusServlet extends HttpServlet {

    private ComplaintDAO complaintDAO;

    @Override
    public void init() {
        complaintDAO = new ComplaintDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        Object role = (session == null) ? null : session.getAttribute("role");

        if (!ResidentRole.OWNER.equals(role) &&
                !ResidentRole.SUPER_ADMIN.equals(role)) {

            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        try {

            Long complaintId = Long.parseLong(
                    req.getParameter("complaintId"));

            ComplaintStatus status = ComplaintStatus.valueOf(
                    req.getParameter("status"));

            boolean updated = complaintDAO.updateComplaintStatus(
                    complaintId, status);

            if (updated) {
                resp.sendRedirect(req.getContextPath()
                        + "/owner/complaints?success=true");
            } else {
                resp.sendRedirect(req.getContextPath()
                        + "/owner/complaints?error=failed");
            }

        } catch (IllegalArgumentException e) {

            resp.sendRedirect(req.getContextPath()
                    + "/owner/complaints?error=invalid");
        }
    }
}
