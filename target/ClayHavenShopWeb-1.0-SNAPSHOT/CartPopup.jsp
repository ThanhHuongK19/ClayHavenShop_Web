<%@page import="model.CartItem"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.Product" %>

<%
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
    double totalPrice = 0;
    if (cart != null) {
        for (CartItem item : cart.values()) {
            totalPrice += item.getProduct().getPrice() * item.getQuantity();
        }
    }
%>
<link rel="stylesheet" href="css/cartPopup.css"/>
<link rel="stylesheet" href="css/style.css"/>
<body>
    <!-- Overlay -->
    <div id="cart-overlay" class="overlay">
        <div class="cart-popup">
            <span class="close-btn" onclick="closeCart()">&times;</span>
            <h2>Your Cart</h2>

            <div class="cart-content">
                <% if (cart != null && !cart.isEmpty()) { %>
                <ul>
                    <% for (CartItem item : cart.values()) {
                            Product prod = item.getProduct();
                            int qty = item.getQuantity();
                    %>
                    <li>
                        <img src="<%= prod.getImgUrl()%>" alt="<%= prod.getName()%>">
                        <div class="cart-info">
                            <p class="name"><%= prod.getName()%></p>
                            <p>Qty: <%= qty%></p>
                            <p>Price: $<%= String.format("%.2f", prod.getPrice())%></p>
                        </div>
                        <form action="RemoveProductServlet" method="post">
                            <input type="hidden" name="productId" value="<%= prod.getId()%>">
                            <button type="submit" class="remove-btn" onclick="removeFromCart(<%= prod.getId()%>)">&times;</button>
                        </form>
                    </li>
                    <% }%>
                </ul>
                <div class="cart-total">Total: $<%= String.format("%.2f", totalPrice)%></div>
                <form action="CheckoutServlet" method="get">
                    <button type="submit" class="checkout-btn">Checkout</button>
                </form>
                <% } else { %>
                <p class="empty">No items in your cart.</p>
                <% } %>

            </div>
        </div>
    </div>
</body>
<%
    String alert = (String) request.getAttribute("alertMessage");
    if (alert != null && !alert.isEmpty()) {
%>
<script>
    alert("<%= alert%>");
</script>
<%
    }
%>

<script src="js/script.js"></script>
