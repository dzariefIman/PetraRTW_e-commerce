<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, petra.model.Cart, java.math.BigDecimal" %>
<%
    request.setAttribute("pageTitle", "Shopping Cart");
    request.setAttribute("activePage", "cart");
    List<Cart> cartItems = (List<Cart>) request.getAttribute("cartItems");
    if (cartItems == null) { cartItems = new ArrayList<Cart>(); }

    List<Cart> inStockItems = new ArrayList<Cart>();
    List<Cart> outOfStockItems = new ArrayList<Cart>();
    for (Cart item : cartItems) {
        if (item.isOutOfStock()) {
            outOfStockItems.add(item);
        } else {
            inStockItems.add(item);
        }
    }

    BigDecimal subtotal = BigDecimal.ZERO;
    for (Cart item : inStockItems) {
        subtotal = subtotal.add(item.getSubtotal());
    }
    BigDecimal shipping = BigDecimal.valueOf(4.50);
    BigDecimal total = subtotal.add(shipping);

    String ctx = request.getContextPath();

    // One-time messages from changing size (set by CartServlet)
    String cartPageMsg = (String) session.getAttribute("cartPageMsg");
    String cartPageError = (String) session.getAttribute("cartPageError");
    session.removeAttribute("cartPageMsg");
    session.removeAttribute("cartPageError");
%>
<%!
    // Size dropdown for one cart line. Sizes with no stock cannot be chosen.
    private String sizeSelect(String ctx, Cart item) {
        StringBuilder sb = new StringBuilder();
        sb.append("<form action=\"").append(ctx).append("/cart\" method=\"post\" class=\"cart-size-form\">");
        sb.append("<input type=\"hidden\" name=\"action\" value=\"change_size\">");
        sb.append("<input type=\"hidden\" name=\"cartId\" value=\"").append(item.getCartId()).append("\">");
        sb.append("<label class=\"cart-item-meta\" for=\"size").append(item.getCartId()).append("\">Size:</label>");
        sb.append("<select name=\"size\" id=\"size").append(item.getCartId()).append("\" class=\"cart-size-select\" onchange=\"this.form.submit()\">");
        for (String sz : new String[]{"S", "M", "L", "XL"}) {
            int st = item.getStockForSize(sz);
            boolean current = sz.equals(item.getSize());
            sb.append("<option value=\"").append(sz).append("\"");
            if (current) sb.append(" selected");
            if (st <= 0 && !current) sb.append(" disabled");
            sb.append(">").append(sz).append(st > 0 ? " (" + st + " left)" : " (out of stock)").append("</option>");
        }
        sb.append("</select></form>");
        return sb.toString();
    }
%>
<jsp:include page="/WEB-INF/jsp/customer/_header.jsp" />

<div class="page-header">
    <h1>Shopping Cart</h1>
</div>

<% if (cartPageMsg != null) { %>
    <div class="msg msg-success"><%= cartPageMsg %></div>
<% } %>
<% if (cartPageError != null) { %>
    <div class="msg msg-error"><%= cartPageError %></div>
<% } %>

<% if (cartItems.isEmpty()) { %>
    <div class="empty-state">
        <svg width="64" height="64" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
            <circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/><path d="M 1 1 h 4 l 2.68 13.39 a 2 2 0 0 0 2 1.61 h 9.72 a 2 2 0 0 0 2 -1.61 L 23 6 H 6"/>
        </svg>
        <h3>Your Cart is Empty</h3>
        <p>Start shopping to add items to your cart!</p>
        <a href="<%= ctx %>/home" class="btn btn-primary mt-15">Continue Shopping</a>
    </div>
<% } else { %>
    <div class="cart-layout">
        <div>
            <% if (!inStockItems.isEmpty()) { %>
                <% for (Cart item : inStockItems) { %>
                    <div class="cart-item">
                        <div class="cart-item-image">
                            <% if (item.getProductImage() != null && !item.getProductImage().isEmpty()) { %>
                                <img src="<%= ctx + "/" + item.getProductImage() %>" alt="<%= item.getTitle() %>">
                            <% } else { %>
                                <div class="product-image placeholder" style="width:140px;height:140px;font-size:2rem;">
                                    <%= item.getTitle() != null && !item.getTitle().isEmpty() ? item.getTitle().substring(0, 1).toUpperCase() : "P" %>
                                </div>
                            <% } %>
                        </div>
                        <div class="cart-item-info">
                            <div class="cart-item-title"><%= item.getTitle() %></div>
                            <div class="cart-item-price">RM <%= String.format("%.2f", item.getPrice()) %></div>
                            <% if (item.getSize() != null && !item.getSize().isEmpty()) { %>
                                <%= sizeSelect(ctx, item) %>
                            <% } %>
                            <div class="cart-item-meta">Stock: <%= item.getStock() %> available</div>
                            <div class="cart-item-actions">
                                <form action="<%= ctx %>/cart" method="post" class="flex items-center gap-8">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="cartId" value="<%= item.getCartId() %>">
                                    <button type="button" class="qty-btn" onclick="this.nextElementSibling.stepDown();this.form.submit();">&minus;</button>
                                    <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" max="<%= item.getStock() %>" class="qty-input" readonly>
                                    <button type="button" class="qty-btn" onclick="this.previousElementSibling.stepUp();this.form.submit();">+</button>
                                </form>
                                <a href="<%= ctx %>/cart?action=remove&cartId=<%= item.getCartId() %>" class="cart-item-remove" onclick="return confirm('Remove <%= item.getTitle() != null ? item.getTitle().replace("\\", "").replace("'", "\\'").replace("\"", "") : "this item" %> (size <%= item.getSize() %>) from your cart?');">Remove</a>
                            </div>
                            <div class="cart-item-meta mt-10">Subtotal: RM <%= String.format("%.2f", item.getSubtotal()) %></div>
                        </div>
                    </div>
                <% } %>
            <% } %>

            <% if (!outOfStockItems.isEmpty()) { %>
                <div class="out-of-stock-section">
                    <div class="out-of-stock-header">Out of Stock</div>
                    <% for (Cart item : outOfStockItems) { %>
                        <div class="cart-item out-of-stock-item">
                            <div class="cart-item-image">
                                <% if (item.getProductImage() != null && !item.getProductImage().isEmpty()) { %>
                                    <img src="<%= ctx + "/" + item.getProductImage() %>" alt="<%= item.getTitle() %>">
                                <% } else { %>
                                    <div class="product-image placeholder" style="width:140px;height:140px;font-size:2rem;">
                                        <%= item.getTitle() != null && !item.getTitle().isEmpty() ? item.getTitle().substring(0, 1).toUpperCase() : "P" %>
                                    </div>
                                <% } %>
                            </div>
                            <div class="cart-item-info">
                                <div class="cart-item-title"><%= item.getTitle() %></div>
                                <div class="cart-item-price">RM <%= String.format("%.2f", item.getPrice()) %></div>
                                <% if (item.getSize() != null && !item.getSize().isEmpty()) { %>
                                    <%= sizeSelect(ctx, item) %>
                                <% } %>
                                <div class="cart-item-meta">Qty: <%= item.getQuantity() %></div>
                                <a href="<%= ctx %>/cart?action=remove&cartId=<%= item.getCartId() %>" class="cart-item-remove" onclick="return confirm('Remove <%= item.getTitle() != null ? item.getTitle().replace("\\", "").replace("'", "\\'").replace("\"", "") : "this item" %> (size <%= item.getSize() %>) from your cart?');">Remove</a>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } %>
        </div>

        <div class="cart-summary">
            <h3>Order Summary</h3>
            <div class="cart-summary-row">
                <span>Subtotal</span>
                <span>RM <%= String.format("%.2f", subtotal) %></span>
            </div>
            <div class="cart-summary-row">
                <span>Shipping</span>
                <span>RM <%= String.format("%.2f", shipping) %></span>
            </div>
            <div class="cart-summary-total">
                <span>Total</span>
                <span>RM <%= String.format("%.2f", total) %></span>
            </div>
            <% if (inStockItems.isEmpty()) { %>
                <button type="button" class="btn btn-block mt-15" style="background:#ccc;color:#666;cursor:not-allowed;" disabled>Proceed to Checkout</button>
            <% } else { %>
                <a href="<%= ctx %>/checkout" class="btn btn-primary btn-block mt-15">Proceed to Checkout</a>
            <% } %>
            <a href="<%= ctx %>/home" class="btn btn-outline btn-block mt-10">Continue Shopping</a>
        </div>
    </div>
<% } %>

<jsp:include page="/WEB-INF/jsp/customer/_footer.jsp" />