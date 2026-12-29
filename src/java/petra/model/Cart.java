package petra.model;

import java.math.BigDecimal;

public class Cart {
    private int cartId;
    private int custId;
    private int productId;
    private String title;
    private BigDecimal price;
    private String productImage;
    private String size;
    private int quantity;
    private int stock;

    public Cart() {}

    public int getCartId() { return cartId; }
    public void setCartId(int cartId) { this.cartId = cartId; }
    public int getCustId() { return custId; }
    public void setCustId(int custId) { this.custId = custId; }
    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }
    public String getProductImage() { return productImage; }
    public void setProductImage(String productImage) { this.productImage = productImage; }
    public String getSize() { return size; }
    public void setSize(String size) { this.size = size; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }
    // Stock of every size of this product, so the cart can offer a size change
    private int stockS, stockM, stockL, stockXL;
    public void setSizeStock(int s, int m, int l, int xl) { stockS = s; stockM = m; stockL = l; stockXL = xl; }
    public int getStockForSize(String sz) {
        if ("S".equals(sz)) return stockS;
        if ("M".equals(sz)) return stockM;
        if ("L".equals(sz)) return stockL;
        if ("XL".equals(sz)) return stockXL;
        return 0;
    }
    public boolean isOutOfStock() { return stock <= 0; }
    public boolean exceedsStock() { return quantity > stock; }
    public BigDecimal getSubtotal() { return price.multiply(BigDecimal.valueOf(quantity)); }
}
