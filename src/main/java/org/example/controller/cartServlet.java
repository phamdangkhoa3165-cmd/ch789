package org.example.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.model.business.Cart;
import org.example.model.business.LineItem;
import org.example.model.business.Product;
import org.example.model.data.ProductIO;

import java.io.IOException;

@WebServlet("/cart")
public class cartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = "/index.html";
        String action = request.getParameter("action");
        if (action == null) {
            action = "cart";
        }

        if (action.equals("shop")) {
            url = "/loadProducts";
        } else if (action.equals("checkout")) {
            Cart cart = getCart(request);
            if (cart == null || cart.getItems().isEmpty()) {
                url = "/cart.jsp";
            } else {
                url = "/checkout.jsp";
            }
        } else if (action.equals("placeOrder")) {
            Cart cart = getCart(request);
            if (cart == null || cart.getItems().isEmpty()) {
                url = "/cart.jsp";
            } else if (!hasValidCheckoutDetails(request)) {
                request.setAttribute("checkoutError", "Please complete all fields with a valid email address.");
                url = "/checkout.jsp";
            } else {
                request.getSession().removeAttribute("cart");
                url = "/loadProducts";
            }
        } else if (action.equals("remove")) {
            Cart cart = getCart(request);
            String productCode = request.getParameter("productCode");
            Product product = productCode == null
                    ? null : ProductIO.getProduct(productCode, getServletContext());
            if (cart != null && product != null) {
                cart.removeItem(new LineItem(product, 0));
            }
            request.getSession().setAttribute("cart", cart == null ? new Cart() : cart);
            url = "/cart.jsp";
        } else if (action.equals("cart") || action.equals("update")) {
            HttpSession session = request.getSession();
            Cart cart = (Cart) session.getAttribute("cart");
            if (cart == null) {
                cart = new Cart();
            }

            String productCode = request.getParameter("productCode");
            if (productCode != null) {
                Product product = ProductIO.getProduct(productCode, getServletContext());
                if (product != null) {
                    int quantity = parseQuantity(request.getParameter("quantity"));
                    LineItem lineItem = new LineItem(product, quantity);

                    if (action.equals("update")) {
                        cart.updateItem(lineItem);
                    } else if (quantity > 0) {
                        cart.addItem(lineItem);
                    } else {
                        cart.removeItem(lineItem);
                    }
                }
            }

            session.setAttribute("cart", cart);
            url = "/cart.jsp";
        }

        getServletContext().getRequestDispatcher(url).forward(request, response);
    }

    private Cart getCart(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session == null ? null : (Cart) session.getAttribute("cart");
    }

    private boolean hasValidCheckoutDetails(HttpServletRequest request) {
        String[] requiredFields = {"fullName", "email", "address", "city", "postalCode"};
        for (String field : requiredFields) {
            String value = request.getParameter(field);
            if (value == null || value.trim().isEmpty()) {
                return false;
            }
        }

        String email = request.getParameter("email").trim();
        return email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$");
    }

    private int parseQuantity(String quantityString) {
        if (quantityString == null) {
            return 1;
        }
        try {
            int quantity = Integer.parseInt(quantityString.trim());
            return quantity < 0 ? 1 : quantity;
        } catch (NumberFormatException exception) {
            return 1;
        }
    }

}
