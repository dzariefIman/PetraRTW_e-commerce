package petra.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import petra.dao.CartDAO;
import petra.dao.ProductDAO;
import petra.model.Cart;
import petra.model.Product;

public class CartServlet extends HttpServlet {

    private CartDAO cartDAO = new CartDAO();
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        int custId = (Integer) session.getAttribute("userId");

        String action = req.getParameter("action");

        if ("remove".equals(action)) {
            int cartId = parseInt(req.getParameter("cartId"));
            if (cartId > 0) {
                try {
                    cartDAO.removeItem(cartId);
                } catch (SQLException e) {
                    throw new ServletException(e);
                }
            }
        resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        try {
            List<Cart> items = cartDAO.findByCustId(custId);
            req.setAttribute("cartItems", items);
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        req.getRequestDispatcher("/WEB-INF/jsp/customer/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession();
        int custId = (Integer) session.getAttribute("userId");

        String action = req.getParameter("action");

        try {
            if ("add".equals(action)) {
                int productId = parseInt(req.getParameter("productId"));
                String size = req.getParameter("size") != null ? req.getParameter("size") : "";
                int qty = Math.max(1, parseInt(req.getParameter("quantity")));

                if (productId <= 0 || size.isEmpty()) {
                    resp.sendRedirect(req.getContextPath() + "/product?id=" + productId);
                    return;
                }

                Product p = productDAO.findById(productId);
                if (p == null) {
                    resp.sendRedirect(req.getContextPath() + "/home");
                    return;
                }

                int available = p.getStockForSize(size);
                Cart existing = cartDAO.findExisting(custId, productId, size);
                int currentQty = existing != null ? existing.getQuantity() : 0;
                int newTotal = currentQty + qty;

                if (newTotal > available) {
                    newTotal = available;
                }
                if (newTotal <= 0) {
                    resp.sendRedirect(req.getContextPath() + "/product?id=" + productId);
                    return;
                }

                if (existing != null) {
                    cartDAO.updateQuantity(existing.getCartId(), newTotal);
                } else {
                    cartDAO.addItem(custId, productId, size, qty);
                }

                session.setAttribute("cartMsg", "Item added to cart!");
                resp.sendRedirect(req.getContextPath() + "/product?id=" + productId);
                return;

            } else if ("update".equals(action)) {
                int cartId = parseInt(req.getParameter("cartId"));
                int qty = Math.max(0, parseInt(req.getParameter("quantity")));
                if (cartId > 0) {
                    if (qty <= 0) {
                        cartDAO.removeItem(cartId);
                    } else {
                        cartDAO.updateQuantity(cartId, qty);
                    }
                }
            } else if ("change_size".equals(action)) {
                int cartId = parseInt(req.getParameter("cartId"));
                String newSize = req.getParameter("size");
                boolean validSize = "S".equals(newSize) || "M".equals(newSize) || "L".equals(newSize) || "XL".equals(newSize);
                Cart item = cartId > 0 ? cartDAO.findById(cartId, custId) : null;
                if (item != null && validSize && !newSize.equals(item.getSize())) {
                    int available = item.getStockForSize(newSize);
                    if (available <= 0) {
                        session.setAttribute("cartPageError", "Size " + newSize + " of " + item.getTitle() + " is out of stock. Please choose another size.");
                    } else {
                        Cart sameSize = cartDAO.findExisting(custId, item.getProductId(), newSize);
                        int wanted = item.getQuantity() + (sameSize != null ? sameSize.getQuantity() : 0);
                        int newQty = Math.min(wanted, available);
                        if (sameSize != null) {
                            // This size is already in the cart: combine the two lines into one
                            cartDAO.updateQuantity(sameSize.getCartId(), newQty);
                            cartDAO.removeItem(cartId);
                        } else {
                            cartDAO.updateSizeAndQuantity(cartId, newSize, newQty);
                        }
                        String msg = "Size of " + item.getTitle() + " changed to " + newSize + ".";
                        if (sameSize != null) msg += " It was already in your cart in this size, so the quantities were combined.";
                        if (newQty < wanted) msg += " Quantity set to " + newQty + " because only " + available + (available == 1 ? " is" : " are") + " in stock.";
                        session.setAttribute("cartPageMsg", msg);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        resp.sendRedirect(req.getContextPath() + "/cart");
    }

    private int parseInt(String val) {
        try { return Integer.parseInt(val); } catch (Exception e) { return 0; }
    }
}