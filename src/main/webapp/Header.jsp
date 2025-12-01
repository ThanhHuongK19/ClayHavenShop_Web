<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("username");
%>
<link rel="stylesheet" href="css/style.css" />

<header id="main-header">
    <div class="container">
        <nav class="nav-left">
            <a href="HomeServlet">Home</a>
            <a href="#">About</a>
            <a href="HomeServlet">Shop</a>
            <a href="#">Pages</a>
            <a href="#">Get Pro</a>
        </nav>

        <div class="logo">ClayHaven</div>

        <div class="nav-right">
            <form action="HomeServlet" method="get">
                <div class="search-box">
                    <input type="text" name="keyword" placeholder="Search..."
                           value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : ""%>" />
                    <button type="submit">
                        <img src="https://cdn-icons-png.flaticon.com/512/149/149852.png" alt="Search" />
                    </button>
                </div>
            </form>

            <div class="icons">
                <% if (username != null) {%>
                <span class="user-welcome">Welcome! <%= username%></span>
                <a href="LogoutServlet" class="logout-link"><img src="https://cdn-icons-png.flaticon.com/128/19006/19006823.png" alt="Logout" width="16"/></a>
                    <% } else { %>
                <a href="?login" onclick="openLogin(); return false;">
                    <img src="https://cdn-icons-png.flaticon.com/128/3917/3917711.png" alt="User Icon" width="16" />
                    Login
                </a>
                <% } %>

                <%
                    Integer cartCount = (Integer) session.getAttribute("cartCount");
                    if (cartCount == null)
                        cartCount = 0;
                %>
                <a href="javascript:void(0);" onclick="openCart(); return false;">
                    <img src="https://cdn-icons-png.flaticon.com/128/3916/3916627.png" alt="Cart Icon" width="16" />
                    <span>(<%= cartCount%>)</span>
                </a>
            </div>
        </div>
    </div>
</header>
<script src="js/script.js"></script>