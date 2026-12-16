package com.chinnu.servlets;

import java.io.IOException;

import com.chinnu.dao.ResidentDAO;
import com.chinnu.entity.Resident;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class ResidentRigisterServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String emial = req.getParameter("email");
		
		ResidentDAO dao = new ResidentDAO();
		if(dao.getResident(emial)!=null)
		{
			req.setAttribute("error", "Email already exists...!!");
			req.getRequestDispatcher("residentRigister.jsp").forward(req, resp);
			return;
		}
		String fullName = req.getParameter("fullName");
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		String phoneNumber = req.getParameter("phoneNumber");
		String flatNumber = req.getParameter("flatNumber");
		
		
		Resident resident = new Resident();
		resident.setEmail(emial);
		resident.setUsername(username);
		resident.setFullName(fullName);
		resident.setFlatNumber(flatNumber);
		resident.setPassword(password);
		resident.setPhoneNumber(phoneNumber);
		
		dao.saveResident(resident);
		
		req.setAttribute("Success", "Resident registration succesfull");
		req.getRequestDispatcher("index.jsp").forward(req, resp);
		 
	}
}
