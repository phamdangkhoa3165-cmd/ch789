package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.model.business.Product;
import org.example.model.data.ProductIO;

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
            case "checkUser":
                url = checkUser(request);
                break;
            case "register":
                url = register(request, response);
                break;
            case "viewCookies":
                request.setAttribute("cookies", request.getCookies());
                url = "/view-cookies.jsp";
                break;
            case "deleteCookies":
                deletePersistentCookies(request, response);
                response.sendRedirect(response.encodeRedirectURL(
                        request.getContextPath() + "/loadProducts"));
                return;
            default:
                String email = getCookieValue(request, "userEmail");
                request.setAttribute("userEmail", email);
                request.setAttribute("products", ProductIO.getProducts(getServletContext()));
                url = "/downloads.jsp";
                break;
        }

        getServletContext().getRequestDispatcher(url).forward(request, response);
    }

    private String checkUser(HttpServletRequest request) throws IOException {
        request.setAttribute("userEmail", getCookieValue(request, "userEmail"));
        request.setAttribute("products", ProductIO.getProducts(getServletContext()));
        String productCode = request.getParameter("productCode");
        Product product = ProductIO.getProduct(productCode, getServletContext());
        if (product == null) {
            request.setAttribute("downloadError", "Select a valid product before opening its download page.");
            return "/downloads.jsp";
        }

        HttpSession session = request.getSession();
        session.setAttribute("product", product);
        return "/downloads.jsp";
    }

    private String register(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String email = request.getParameter("email");
        String firstName = request.getParameter("firstName");
        if (email == null || email.trim().isEmpty()
                || firstName == null || firstName.trim().isEmpty()) {
            request.setAttribute("registerError", "Please enter your first name and email address.");
            return "/register.jsp";
        }

        email = email.trim();
        firstName = firstName.trim();
        if (!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            request.setAttribute("registerError", "Please enter a valid email address.");
            return "/register.jsp";
        }

        Cookie emailCookie = new Cookie("userEmail", email);
        emailCookie.setMaxAge(60 * 60 * 24 * 365);
        emailCookie.setPath("/");
        response.addCookie(emailCookie);

        Cookie firstNameCookie = new Cookie("userFirstName", firstName);
        firstNameCookie.setMaxAge(60 * 60 * 24 * 365);
        firstNameCookie.setPath("/");
        response.addCookie(firstNameCookie);

        request.setAttribute("userEmail", email);
        request.setAttribute("products", ProductIO.getProducts(getServletContext()));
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
