package com.chinnu.servlets;

import java.io.IOException;

import com.chinnu.dao.ResidentDAO;
import com.chinnu.enums.ResidentRole;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/makeOwner")
public class MakeOwnerServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		// Check whether the logged-in user is an OWNER
		if (session == null || !ResidentRole.SUPER_ADMIN.equals(session.getAttribute("role"))) {

			resp.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		// Get the selected resident's email from the JSP form
		String email = req.getParameter("emailToPromot");

		if (email == null || email.trim().isEmpty()) {
			resp.sendRedirect(req.getContextPath() + "/owner/residents?promotion=failed");
			return;
		}

		ResidentDAO dao = new ResidentDAO();

		// Promote the selected resident
		boolean result = dao.promoteToOwner(email.trim());

		if (result) {
			resp.sendRedirect(req.getContextPath() + "/owner/residents?promotion=success");
		} else {
			resp.sendRedirect(req.getContextPath() + "/owner/residents?promotion=failed");
		}
	}

}
