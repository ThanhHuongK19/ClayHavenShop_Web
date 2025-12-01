package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import model.Product;
import service.ProductsService;
import util.CartUtils;

@WebServlet(name = "DetailProductServlet", urlPatterns = {"/DetailProduct"})
public class DetailProductServlet extends HttpServlet {

    ProductsService proService = new ProductsService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");

        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect("HomeServlet");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);
            Product pro = proService.getProductById(id);

            if (pro == null) {
                response.sendRedirect("HomeServlet"); // ID không tồn tại
                return;
            }

            // Lấy cartCount từ session (nếu có)
            HttpSession session = request.getSession();
            Integer cartCount = (Integer) session.getAttribute("cartCount");
            if (cartCount == null) {
                cartCount = 0;
            }
            session.setAttribute("cartCount", cartCount);

            // Gửi sản phẩm sang view
            request.setAttribute("product", pro);
            RequestDispatcher dispatcher = request.getRequestDispatcher("DetailProduct.jsp");
            dispatcher.forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("HomeServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Kiểm tra đã đăng nhập chưa
        String username = (String) session.getAttribute("username");
        if (username == null) {
            response.sendRedirect("LoginPopup.jsp?error=login_required");
            return;
        }

        try {
            int proId = Integer.parseInt(request.getParameter("productId"));
            int qty = Integer.parseInt(request.getParameter("qty"));

            Product pro = proService.getProductById(proId);
            if (pro == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Product not found.");
                return;
            }

            // Gọi CartUtils để thêm vào giỏ
            boolean isNewProduct = CartUtils.addToCart(session, pro, qty);

            // Nếu là sản phẩm mới, thì tăng cartCount
            Integer cartCount = (Integer) session.getAttribute("cartCount");
            if (cartCount == null) cartCount = 0;
            if (isNewProduct) {
                cartCount += 1;
            }
            session.setAttribute("cartCount", cartCount);
            request.setAttribute("message", "Added to cart!!!");

            // Cập nhật tổng giá
            double totalPrice = CartUtils.calculateTotalPrice(session);
            session.setAttribute("totalPrice", totalPrice);

            request.setAttribute("alertMessage", "Added to cart successfully !");
            
            // Quay lại DetailProduct.jsp
            request.setAttribute("product", pro);
            RequestDispatcher dispatcher = request.getRequestDispatcher("DetailProduct.jsp");
            dispatcher.forward(request, response);

        } catch (NumberFormatException e) {
                response.sendRedirect("HomeServlet?error=invalid-input");
        }
    }

    @Override
    public String getServletInfo() {
        return "Handles product detail and add to cart logic";
    }
}
