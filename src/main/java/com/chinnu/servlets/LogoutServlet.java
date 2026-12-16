
package com.chinnu.servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Get the existing session
        HttpSession session = req.getSession(false);

        // 2. Clear all session data
        if (session != null) {
            session.invalidate();
        }

        // 3. Expire the session cookie in the browser
        Cookie cookie = new Cookie("JSESSIONID", "");
        cookie.setMaxAge(0);
        cookie.setPath(req.getContextPath().isEmpty()
                ? "/" : req.getContextPath());

        resp.addCookie(cookie);

        // 4. Redirect to login page
        resp.sendRedirect(req.getContextPath() + "/index.jsp");
    }
}
