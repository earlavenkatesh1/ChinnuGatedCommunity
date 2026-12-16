
package com.chinnu.servlets;

import java.io.IOException;
import java.util.List;

import com.chinnu.dao.ComplaintDAO;
import com.chinnu.entity.Complaint;
import com.chinnu.enums.ResidentRole;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/owner/complaints")
public class OwnerComplaintsServlet extends HttpServlet {

    private ComplaintDAO complaintDAO;

    @Override
    public void init() {
        complaintDAO = new ComplaintDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        Object role = (session == null) ? null : session.getAttribute("role");

        if (!ResidentRole.OWNER.equals(role) &&
                !ResidentRole.SUPER_ADMIN.equals(role)) {

            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        List<Complaint> complaints = complaintDAO.getAllComplaints();

        req.setAttribute("complaints", complaints);

        req.getRequestDispatcher("/owner/complaints.jsp")
                .forward(req, resp);
    }
}
