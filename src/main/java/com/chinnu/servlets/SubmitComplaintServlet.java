
package com.chinnu.servlets;

import java.io.IOException;

import com.chinnu.dao.ResidentDAO;
import com.chinnu.dao.ComplaintDAO;
import com.chinnu.entity.Complaint;
import com.chinnu.entity.Resident;
import com.chinnu.enums.ComplaintCategory;
import com.chinnu.enums.ComplaintStatus;
import com.chinnu.enums.ResidentRole;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/submitComplaint")
public class SubmitComplaintServlet extends HttpServlet {

    private ResidentDAO residentDAO;
    private ComplaintDAO complaintDAO;

    @Override
    public void init() {
        residentDAO = new ResidentDAO();
        complaintDAO = new ComplaintDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Check login session
        HttpSession session = req.getSession(false);

        if (session == null ||
            !ResidentRole.RESIDENT.equals(session.getAttribute("role"))) {

            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        // 2. Get logged-in resident ID from session
        String email = (String) session.getAttribute("email");

        if (email == null) {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        // 3. Get complaint details from form
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String categoryValue = req.getParameter("category");

        if (title == null || title.trim().isEmpty() ||
            description == null || description.trim().isEmpty() ||
            categoryValue == null || categoryValue.trim().isEmpty()) {

            resp.sendRedirect(req.getContextPath()
                    + "/resident/submit-complaint.jsp?error=empty");
            return;
        }

        try {

            // 4. Find the resident from database
        	Resident resident = residentDAO.getResident(email);

            if (resident == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND,
                        "Resident not found");
                return;
            }

            // 5. Create Complaint object
            Complaint complaint = new Complaint();

            complaint.setTitle(title.trim());
            complaint.setDescription(description.trim());
            complaint.setCategory(
                    ComplaintCategory.valueOf(categoryValue));
            complaint.setStatus(ComplaintStatus.PENDING);
            complaint.setResident(resident);

            // 6. Save complaint
            boolean saved = complaintDAO.saveComplaint(complaint);

            if (saved) {
                resp.sendRedirect(req.getContextPath()
                        + "/resident/complaint-history.jsp?success=true");
            } else {
                resp.sendRedirect(req.getContextPath()
                        + "/resident/submit-complaint.jsp?error=failed");
            }

        } catch (IllegalArgumentException e) {

            resp.sendRedirect(req.getContextPath()
                    + "/resident/submit-complaint.jsp?error=invalid");
        }
    }
}
