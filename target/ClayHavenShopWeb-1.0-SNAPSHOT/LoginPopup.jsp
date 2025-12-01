<%-- 
    Document   : LoginPopup
    Created on : Jul 10, 2025, 9:17:29 AM
    Author     : FPTSHOP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String user = (String) session.getAttribute("username");
    boolean isLoggedIn = user != null;
%>
<link rel="stylesheet" href="css/style.css" />
<body>
    <!-- LOGIN POPUP OVERLAY -->
    <%
        if (!isLoggedIn) {
    %>
    <div id="login-overlay" class="overlay">
        <div class="login-popup">
            <span class="close-btn" onclick="closeLogin()">&times;</span>
            <h2>Login</h2>
            <form action="LoginServlet" method="post">
                <input type="text" name="username" placeholder="Username or Email Address *" />
                <input type="password" name="password" placeholder="Password" />
                <div class="remember-me">
                    <label><input type="checkbox" name="remember" /> Remember me</label>
                    <a href="#">Forgot your password?</a>
                </div>
                <button type="submit" class="login-btn">Login</button>
                <button type="button" class="register-btn">Register</button>
            </form>
        </div>
    </div>
    <% }%>
</body>

<script src="js/script.js"></script>