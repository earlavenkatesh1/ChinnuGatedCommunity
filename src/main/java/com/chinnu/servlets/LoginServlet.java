package com.chinnu.servlets;

import java.io.IOException;

import com.chinnu.dao.ResidentDAO;
import com.chinnu.entity.Resident;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		
		ResidentDAO dao = new ResidentDAO();
		
		Resident resident = dao.isValid(username, password);
		if(resident != null) {
			HttpSession session = req.getSession(true);
		    session.setAttribute("username", username);
		    session.setAttribute("userId", resident.getResidentId());
		    session.setAttribute("email", resident.getEmail());
		    session.setAttribute("fullName", resident.getFullName());
		    session.setAttribute("role", resident.getRole());
		    session.setAttribute("phone", resident.getPhoneNumber());

		    if (resident.getRole().name().equalsIgnoreCase("owner")) {
		    	resp.sendRedirect(req.getContextPath() + "/adminDashboard");
		    } 
		    else if (resident.getRole().name().equalsIgnoreCase("SUPER_ADMIN")) {

		    	resp.sendRedirect(req.getContextPath() + "/adminDashboard");

		    }
		    else {
		    	resp.sendRedirect(req.getContextPath() + "/residentDashboard");
		    }
		}
		else {
			req.setAttribute("error", "Invalid username or password");
			req.getRequestDispatcher("index.jsp").forward(req,resp);
		}
	}
}
