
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

@WebServlet("/complaintHistory")
public class ComplaintHistoryServlet extends HttpServlet {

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

        List<Complaint> complaints =
                complaintDAO.getComplaintsByResident(email);

        req.setAttribute("complaints", complaints);

        req.getRequestDispatcher("/resident/complaint-history.jsp")
                .forward(req, resp);
    }
}
