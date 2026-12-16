
package com.chinnu.servlets;

import java.io.IOException;
import java.util.List;

import com.chinnu.dao.ResidentDAO;
import com.chinnu.entity.Resident;
import com.chinnu.enums.ResidentRole;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/owner/residents")
public class ResidentsServlet extends HttpServlet {

	private ResidentDAO dao;

	@Override
	public void init() {
		dao = new ResidentDAO();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//    	System.out.println(">>> RESIDENTS SERVLET CALLED <<<");

		HttpSession session = req.getSession(false);

		// Check owner authorization
		if (session == null ||
			    (!ResidentRole.OWNER.equals(session.getAttribute("role")) &&
			     !ResidentRole.SUPER_ADMIN.equals(session.getAttribute("role")))) {

			    resp.sendRedirect(req.getContextPath() + "/index.jsp");
			    return;
			}

		// Fetch all residents from database
		List<Resident> residents = dao.getAllResidents();

//        System.out.println("Total residents fetched: " + residents.size());
//
//        for (Resident resident : residents) {
//            System.out.println(resident.getFullName() + " - " + resident.getEmail());
//        }

		// Send residents list to JSP
		req.setAttribute("residents", residents);

		// Forward request to JSP
		req.getRequestDispatcher("/owner/residents.jsp").forward(req, resp);
	}
}
