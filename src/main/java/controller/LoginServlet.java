package controller;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String pass = request.getParameter("password");
        String remember = request.getParameter("remember");

        // Kiểm tra thiếu thông tin
        if (username == null || pass == null || username.isEmpty() || pass.isEmpty()) {
            response.sendRedirect("HomeServlet?loginError=missing");
            return;
        }

        // Lấy thông tin mặc định từ web.xml (nếu có)
        ServletConfig servletConfig = getServletConfig();
        String defaultUser = servletConfig.getInitParameter("username");
        String defaultPass = servletConfig.getInitParameter("pass");

        boolean isValid = ("admin".equals(username) && "12345".equals(pass))
                || ("dh12@gmail.com".equals(username) && "123".equals(pass))
                || (defaultUser != null && defaultPass != null && username.equals(defaultUser) && pass.equals(defaultPass));

        if (isValid) {
            // Lưu session
            HttpSession session = request.getSession();
            session.setAttribute("username", username);

            // Nếu chọn "remember me" => tạo cookie
            if (remember != null && remember.equals("on")) {
                Cookie loginCookie = new Cookie("username", username);
                loginCookie.setPath("/");
                loginCookie.setMaxAge(60 * 60); // 1h
                response.addCookie(loginCookie);
            }

            // Chuyển hướng về trang chính
            response.sendRedirect("HomeServlet");
        } else {
            // Sai thông tin
            response.sendRedirect("HomeServlet?loginError=invalid");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("HomeServlet");
    }

    @Override
    public String getServletInfo() {
        return "Handles user login and session management";
    }
}
