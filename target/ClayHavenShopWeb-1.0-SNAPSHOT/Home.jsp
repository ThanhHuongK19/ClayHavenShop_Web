<%-- 
    Document   : Home
    Created on : Jul 7, 2025, 5:33:57 PM
    Author     : Thanh Huong
--%>

<%@ page import="java.text.DecimalFormat"%>
<%@ page import="model.Product" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="service.ProductsService" %>
<%
    String contextPath = request.getContextPath();
    List<Product> listPro = (List<Product>) request.getAttribute("listPro");

//    String currentSort = request.getParameter("sort");
//    String sortParam = (currentSort != null && !currentSort.isEmpty()) ? "&sort=" + currentSort : "";
    int totalI = (int) request.getAttribute("totalItem");
    int itemPerPage = (int) request.getAttribute("itemPerPage");
    int currentP = (int) request.getAttribute("currentPage"); 
    int totalP = (int) request.getAttribute("totalPages"); // tong trag
%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>ClayHaven Shop</title>
        <link
            href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&display=swap"
            rel="stylesheet"
            />
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
        <link
            href="https://fonts.googleapis.com/css2?family=Libertinus+Mono&display=swap"
            rel="stylesheet"
            />
        <link rel="stylesheet" href="css/style.css" />
    </head>
    <body>

        <jsp:include page="Header.jsp" />

        <div class="hero">Shop</div>
        <div class="breadcrumb"><a href="HomeServlet" style="text-decoration: none; color: black">Home</a> / Shop</div>

        <div class="shop">
            <form action="HomeServlet" method="get">
                <div class="sorting">
                    <label for="sort-select">Sort by:</label>
                    <select id="sort-select" name="sort" onchange="this.form.submit()">
                        <option value="default">Default Sorting</option>
                        <option value="price-asc" <%= "price-asc".equals(request.getParameter("sort")) ? "selected" : ""%>>Price: Low to High</option>
                        <option value="price-desc" <%= "price-desc".equals(request.getParameter("sort")) ? "selected" : ""%>>Price: High to Low</option>
                        <option value="name-asc" <%= "name-asc".equals(request.getParameter("sort")) ? "selected" : ""%>>Name: A-Z</option>
                        <option value="name-desc" <%= "name-desc".equals(request.getParameter("sort")) ? "selected" : ""%>>Name: Z-A</option>
                    </select>
                </div>
            </form>
            <div class="grid">

                <%
                    if (listPro != null && !listPro.isEmpty()) {
                        for (Product p : listPro) {
                %>
                <div class="product">
                    <a href="<%= request.getContextPath()%>/DetailProduct?id=<%= p.getId()%>">
                        <img src="<%= p.getImgUrl()%>" loading="lazy"/>
                        <p><%= p.getName()%></p>
                    </a>
                    <%
                        DecimalFormat df = new DecimalFormat("0.00");
                        String formattedPrice = df.format(p.getPrice());
                    %>
                    <p class="price">$<%= formattedPrice%></p>
                </div>
                <%
                    }
                } else {
                %>
                <div>Not have products</div>
                <% }%>
            </div>

            <div class="pagination">
                <%
                    if (totalP > 0) {
                        // Previous
                        if (currentP > 1) {
                %>
                <a href="HomeServlet?page=<%= currentP--%>">&laquo; Previous</a>
                <%
                } else {
                %>
                <span class="disabled">&laquo; Previous</span>
                <%
                    }

                    // Page numbers
                    for (int i = 1; i <= totalP; i++) {
                        String activeClass = (i == currentP) ? "active" : "";
                %>
                <a href="HomeServlet?page=<%= i%>" class="<%= activeClass%>"><%= i%></a>
                <%
                    }

                    // Next
                    if (currentP < totalP) {
                %>
                <a href="HomeServlet?page=<%= currentP++%>">Next &raquo;</a>
                <%
                } else {
                %>
                <span class="disabled">Next &raquo;</span>
                <%
                        }
                    }
                %>
            </div>
        </div>

        <div class="insta-gallery">
            <h2>Shop Our Instagram</h2>
            <div class="images">
                <img
                    src="https://demo.templatesjungle.com/clayhaven/images/insta-item1.jpg"
                    />
                <img
                    src="https://demo.templatesjungle.com/clayhaven/images/insta-item2.jpg"
                    />
                <img
                    src="https://demo.templatesjungle.com/clayhaven/images/insta-item3.jpg"
                    />
                <img
                    src="https://demo.templatesjungle.com/clayhaven/images/insta-item4.jpg"
                    />
                <img
                    src="https://demo.templatesjungle.com/clayhaven/images/insta-item5.jpg"
                    />
                <img
                    src="https://demo.templatesjungle.com/clayhaven/images/insta-item6.jpg"
                    />
            </div>
        </div>

        <jsp:include page="LoginPopup.jsp"/>
        <div class="cart-overlay">
            <jsp:include page="CartPopup.jsp" />
        </div>
        <footer>
            <div>
                <h3>Know Our ClayHaven</h3>
                <p>
                    We are the best ceramic supplier in the town. Our main motive is to
                    make your space warm and artistic.
                </p>
            </div>
            <div>
                <h3>Quick Links</h3>
                <p>Home</p>
                <p>About</p>
            </div>
            <div>
                <h3>Help</h3>
                <p>FAQs</p>
                <p>Store policy</p>
            </div>
            <div>
                <h3>Social Links</h3>
                <p>Facebook</p>
                <p>Instagram</p>
            </div>
        </footer>
    </body>
    <script src="js/script.js"></script>
</html>
