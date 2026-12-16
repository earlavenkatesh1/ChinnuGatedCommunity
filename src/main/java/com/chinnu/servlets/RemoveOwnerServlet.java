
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

@WebServlet("/removeOwner")
public class RemoveOwnerServlet extends HttpServlet {

	private ResidentDAO dao;

	@Override
	public void init() {
		dao = new ResidentDAO();
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);

		// Only SUPER_ADMIN can remove OWNER permission
		if (session == null || !ResidentRole.SUPER_ADMIN.equals(session.getAttribute("role"))) {

			resp.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		// Get the selected owner's email
		String email = req.getParameter("emailToRemove");

		if (email == null || email.trim().isEmpty()) {
			resp.sendRedirect(req.getContextPath() + "/owner/residents?promotion=failed");
			return;
		}

		// Remove OWNER permission
		boolean result = dao.removeOwner(email.trim());

		if (result) {
			resp.sendRedirect(req.getContextPath() + "/owner/residents?promotion=removed");
		} else {
			resp.sendRedirect(req.getContextPath() + "/owner/residents?promotion=failed");
		}
	}
}
