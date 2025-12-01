package util;

import jakarta.servlet.http.HttpSession;
import model.Product;
import java.util.LinkedHashMap;
import java.util.Map;
import model.CartItem;

public class CartUtils {

    @SuppressWarnings("unchecked")
    public static boolean addToCart(HttpSession session, Product product, int qty) {
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new LinkedHashMap<>();
        }

        int productId = product.getId();
        boolean isNew = !cart.containsKey(productId);

        if (cart.containsKey(productId)) {
            CartItem item = cart.get(productId);
            item.setQuantity(item.getQuantity() + qty);
        } else {
            cart.put(productId, new CartItem(product, qty));
        }

        session.setAttribute("cart", cart);
        return isNew;
    }

    public static double calculateTotalPrice(HttpSession session) {
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null) {
            return 0;
        }

        return cart.values().stream()
                .mapToDouble(item -> item.getProduct().getPrice() * item.getQuantity())
                .sum();
    }
}
