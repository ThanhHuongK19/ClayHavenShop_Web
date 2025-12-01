<%@ page import="java.text.DecimalFormat"%>
<%@ page import="model.Product" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Product p = (Product) request.getAttribute("product");
%>
<%  if (p == null) {
        response.sendRedirect("HomeServlet");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title><%= (p != null) ? p.getName() : "Product Detail"%> | ClayHaven</title>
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
        <link rel="stylesheet" href="css/detail.css" />
    </head>
    <body>
        <jsp:include page="Header.jsp" />

        <section class="single-product">
            <div class="product-container">
                <div class="product-preview">
                    <img src="<%= p.getImgUrl()%>" alt="<%= p.getName()%>" />
                </div>
                <div class="product-info">
                    <p class="product-title"><%= p.getName()%></p>
                    <div class="rating">★★★★★</div>
                    <div class="product-price"><%
                        DecimalFormat df = new DecimalFormat("0.00");
                        String formattedPrice = df.format(p.getPrice());
                        %>
                        <p class="price">$<%= formattedPrice%></p></div>
                    <p class="product-description">
                        Justo, cum feugiat imperdiet nulla molestie ac vulputate scelerisque
                        amet. Bibendum adipiscing placeramic blandit sit sed quam semper
                        rhoncus. Diam ultrices maecenas consequat eu tortor orci, cras
                        lectus mauris, cras egestas quam venenatis neque.
                    </p>
                    <form action="DetailProduct" method="post">
                        <div class="product-quantity">
                            <button type="button" onclick="decreaseQty()">-</button>
                            <input
                                type="text"
                                id="quantity"
                                name="quantity"
                                value="1"
                                readonly
                                />
                            <button type="button" onclick="increaseQty()">+</button>
                        </div>
                        <input type="hidden" name="productId" value="<%= p.getId()%>" />
                        <input type="hidden" id="qtyHidden" name="qty" value="1" />
                        <button type="submit" class="add-to-cart-btn">Add to cart</button>
                    </form>

                    <div class="meta-product">
                        <p><strong>SKU:</strong> 00<%= p.getId()%></p>
                        <p><strong>Category:</strong> Ceramic, Pottery, Organic</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Mo ta san pham -->
        <section class="product-tabs">
            <div class="tab-header">
                <button class="tab-btn active" onclick="openTab('description')">
                    DESCRIPTION
                </button>
                <button class="tab-btn" onclick="openTab('additional')">
                    ADDITIONAL INFORMATION
                </button>
                <button class="tab-btn" onclick="openTab('reviews')">REVIEWS</button>
            </div>

            <div class="tab-content">
                <div id="description" class="tab-pane active">
                    <p>
                        Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec odio.
                        Quisque volutpat mattis eros. Nullam malesuada erat ut turpis.
                        Suspendisse urna viverra non, semper suscipit, posuere a, pede.
                    </p>
                    <ul>
                        <li>Donec nec justo eget felis facilisis fermentum.</li>
                        <li>Suspendisse urna viverra non, semper suscipit pede.</li>
                        <li>Aliquam porttitor mauris sit amet orci.</li>
                    </ul>
                    <p>
                        Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec odio.
                        Quisque volutpat mattis eros.
                    </p>
                </div>

                <div id="additional" class="tab-pane">
                    <p>
                        Duis aute irure dolor in reprehenderit in voluptate velit esse
                        cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat
                        cupidatat non proident, sunt in culpa qui officia deserunt mollit
                        anim id est laborum. Duis aute irure dolor in reprehenderit in
                        voluptate velit esse cillum dolore eu fugiat nulla pariatur.
                        Excepteur sint occaecat cupidatat non proident, sunt in culpa qui
                        officia deserunt mollit anim id est laborum.
                    </p>
                </div>

                <div id="reviews" class="tab-pane">
                    <p>Phần đánh giá của khách hàng sẽ hiển thị ở đây.</p>
                </div>
            </div>
        </section>
        <div class="insta-gallery">
            <h2>Shop Our Insta</h2>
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
        <jsp:include page="CartPopup.jsp" />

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
