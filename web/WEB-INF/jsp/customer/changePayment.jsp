<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.math.BigDecimal, petra.model.Order" %>
<%
    request.setAttribute("pageTitle", "Choose Payment Method");
    request.setAttribute("activePage", "purchases");
    String error = (String) request.getAttribute("error");
    Order summary = (Order) request.getAttribute("summary");
    BigDecimal total = (BigDecimal) request.getAttribute("total");
    String currentMethod = summary.getPaymentMethod() != null ? summary.getPaymentMethod() : "";
    String ctx = request.getContextPath();
%>
<jsp:include page="/WEB-INF/jsp/customer/_header.jsp" />

<div class="page-header">
    <h1>Choose Payment Method</h1>
</div>

<% if (error != null) { %>
    <div class="msg msg-error"><%= error %></div>
<% } %>

<div class="checkout-layout">
    <div class="card">
        <div class="card-header">Payment Method</div>
        <form action="<%= ctx %>/purchases" method="post">
            <input type="hidden" name="action" value="confirm_change_payment">
            <input type="hidden" name="order_num" value="<%= summary.getOrderNum() %>">
            <div class="payment-options">
                <div class="payment-option">
                    <input type="radio" name="payment_method" value="FPX" id="fpx" required<%= "FPX".equals(currentMethod) ? " checked" : "" %>>
                    <label for="fpx">FPX Online Banking</label>
                </div>
                <div id="fpxBankSection" style="display:none;margin:10px 0 10px 30px;">
                    <label for="bank" style="font-size:13px;font-weight:600;margin-bottom:6px;display:block;">Select Your Bank</label>
                    <select name="bank" id="bank" class="form-input" style="max-width:300px;">
                        <option value="">-- Choose a bank --</option>
                        <option value="MAYBANK2U">Maybank2u</option>
                        <option value="CIMBCLICKS">CIMB Clicks</option>
                        <option value="PUBLIC_BANK">Public Bank</option>
                        <option value="RHB_NOW">RHB Now</option>
                        <option value="HONG_LEONG">Hong Leong Connect</option>
                        <option value="AMBANK">AmBank</option>
                        <option value="BSN">BSN</option>
                        <option value="BANK_ISLAM">Bank Islam</option>
                        <option value="BANK_RAKYAT">Bank Rakyat</option>
                        <option value="AGROBANK">Agrobank</option>
                    </select>
                </div>
                <div class="payment-option">
                    <input type="radio" name="payment_method" value="DEBIT" id="debit"<%= "DEBIT".equals(currentMethod) ? " checked" : "" %>>
                    <label for="debit">Debit Card</label>
                </div>
                <div class="payment-option">
                    <input type="radio" name="payment_method" value="CREDIT" id="credit"<%= "CREDIT".equals(currentMethod) ? " checked" : "" %>>
                    <label for="credit">Credit Card</label>
                </div>
            </div>
            <div class="form-actions mt-20">
                <a href="<%= ctx %>/purchases/detail?order=<%= summary.getOrderNum() %>" class="btn btn-cancel">Back to Order</a>
                <button type="submit" class="btn btn-primary">Continue to Payment</button>
            </div>
        </form>
    </div>

    <div class="cart-summary">
        <div class="card-header">Order Summary</div>
        <div class="cart-summary-row">
            <span>Order Number</span>
            <span>#<%= summary.getOrderNum() %></span>
        </div>
        <div class="cart-summary-row">
            <span>Current Method</span>
            <span><%= currentMethod %></span>
        </div>
        <div class="cart-summary-total">
            <span>Total</span>
            <span>RM <%= String.format("%.2f", total) %></span>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    var fpxRadio = document.getElementById('fpx');
    var debitRadio = document.getElementById('debit');
    var creditRadio = document.getElementById('credit');
    var bankSection = document.getElementById('fpxBankSection');
    var bankSelect = document.getElementById('bank');

    function toggleBank() {
        if (fpxRadio.checked) {
            bankSection.style.display = 'block';
            bankSelect.required = true;
        } else {
            bankSection.style.display = 'none';
            bankSelect.required = false;
            bankSelect.value = '';
        }
    }

    fpxRadio.addEventListener('change', toggleBank);
    debitRadio.addEventListener('change', toggleBank);
    creditRadio.addEventListener('change', toggleBank);

    toggleBank();
});
</script>

<jsp:include page="/WEB-INF/jsp/customer/_footer.jsp" />
