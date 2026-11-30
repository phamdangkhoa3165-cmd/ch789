package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.model.business.User;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Locale;

@WebServlet("/emailList")
public class EmailListServlet extends HttpServlet {
    private static final DateTimeFormatter DATE_FORMAT =
            DateTimeFormatter.ofPattern("MMMM d, yyyy", Locale.US);

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        setCurrentDate(request);
        request.getRequestDispatcher("/email/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        setCurrentDate(request);

        String firstName = trim(request.getParameter("firstName"));
        String lastName = trim(request.getParameter("lastName"));
        String email = trim(request.getParameter("email"));
        if (firstName.isEmpty() || lastName.isEmpty()
                || !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            request.setAttribute("emailListError",
                    "Enter your first name, last name, and a valid email address.");
            request.getRequestDispatcher("/email/index.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession();
        ArrayList<User> users = getUsers(session);
        User user = new User(firstName, lastName, email);
        users.add(user);
        request.setAttribute("user", user);
        request.getRequestDispatcher("/email/thanks.jsp").forward(request, response);
    }

    private void setCurrentDate(HttpServletRequest request) {
        request.setAttribute("currentDate", LocalDate.now().format(DATE_FORMAT));
    }

    private ArrayList<User> getUsers(HttpSession session) {
        Object existingUsers = session.getAttribute("users");
        if (existingUsers instanceof ArrayList<?> users) {
            @SuppressWarnings("unchecked")
            ArrayList<User> typedUsers = (ArrayList<User>) users;
            return typedUsers;
        }

        ArrayList<User> users = new ArrayList<>();
        session.setAttribute("users", users);
        return users;
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}
