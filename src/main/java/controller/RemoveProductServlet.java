package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.Map;
import model.CartItem;

@WebServlet(name = "RemoveProductServlet", urlPatterns = {"/RemoveProductServlet"})
public class RemoveProductServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String productIdStr = request.getParameter("productId");

        try {
            int productId = Integer.parseInt(productIdStr);
            Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");

            if (cart != null && cart.containsKey(productId)) {
                cart.remove(productId);
                session.setAttribute("cart", cart);
            }

            // Cập nhật cartCount và totalPrice
            session.setAttribute("cartCount", cart != null ? cart.size() : 0);

            double totalPrice = 0;
            if (cart != null) {
                for (CartItem item : cart.values()) {
                    totalPrice += item.getProduct().getPrice() * item.getQuantity();
                }
            }
            session.setAttribute("totalPrice", totalPrice);

            // Quay lại trang hiện tại (AJAX hoặc reload)
            response.sendRedirect("HomeServlet"); // Hoặc DetailProduct.jsp hoặc chính trang bạn đang ở

        } catch (NumberFormatException e) {
            response.sendRedirect("HomeServlet?error=invalid_product_id");
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
