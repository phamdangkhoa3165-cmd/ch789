package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/download")
public class DownloadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "downloads";
        }

        String url;
        switch (action) {
            case "register":
                url = register(request, response);
                break;
            case "viewCookies":
                request.setAttribute("cookies", request.getCookies());
                url = "/view-cookies.jsp";
                break;
            case "deleteCookies":
                deletePersistentCookies(request, response);
                url = "/index.jsp";
                break;
            default:
                String email = getCookieValue(request, "userEmail");
                request.setAttribute("userEmail", email);
                url = "/downloads.jsp";
                break;
        }

        getServletContext().getRequestDispatcher(url).forward(request, response);
    }

    // Step 2: save the registered email as a persistent cookie.
    private String register(HttpServletRequest request, HttpServletResponse response) {
        String email = request.getParameter("email");
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("registerError", "Please enter an email address.");
            return "/register.jsp";
        }

        email = email.trim();
        if (!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            request.setAttribute("registerError", "Please enter a valid email address.");
            return "/register.jsp";
        }

        Cookie emailCookie = new Cookie("userEmail", email);
        emailCookie.setMaxAge(60 * 60 * 24 * 365);
        emailCookie.setPath("/");
        response.addCookie(emailCookie);

        request.setAttribute("userEmail", email);
        return "/downloads.jsp";
    }

    // Step 9: read a named cookie and make its value available to a JSP.
    private String getCookieValue(HttpServletRequest request, String name) {
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (cookie.getName().equals(name)) {
                    return cookie.getValue();
                }
            }
        }
        return null;
    }

    // Step 5: maxAge 0 tells the browser to remove each persistent cookie.
    private void deletePersistentCookies(HttpServletRequest request, HttpServletResponse response) {
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if (!cookie.getName().equals("JSESSIONID")) {
                    cookie.setValue("");
                    cookie.setPath("/");
                    cookie.setMaxAge(0);
                    response.addCookie(cookie);
                }
            }
        }
    }
}
