<%@page import="com.voguestreet.dao.ProductDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>

<%@ page import="java.util.List"%>
<%@ page import="com.voguestreet.bean.Cart"%>
<%@ page import="com.voguestreet.bean.Product"%>
<%@ page import="com.voguestreet.bean.Register" %>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils"%>

<%
org.springframework.context.ApplicationContext context =
WebApplicationContextUtils.getRequiredWebApplicationContext(application);

ProductDao productDao = context.getBean(ProductDao.class);
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Checkout</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    .container { max-width: 1200px; margin: 0 auto; padding: 0 24px; }
    .top-bar { background: #0f0f0f; color: #b0b0b0; font-size: 0.75rem; padding: 6px 0; }
    .top-bar .container { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 6px 20px; }
    .top-bar a { color: #b0b0b0; transition: 0.2s; margin: 0 4px; }
    .top-bar a:hover { color: #fff; }
    .main-header { background: #ffffff; box-shadow: 0 1px 8px rgba(0,0,0,0.03); padding: 16px 0; border-bottom: 1px solid #eee; }
    .main-header .container { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 16px; }
    .logo { font-size: 1.9rem; font-weight: 700; letter-spacing: -0.5px; }
    .logo span { color: #b8915c; }
    .page-header { margin: 30px 0 20px; }
    .page-header h1 { font-size: 2.2rem; font-weight: 700; }
    
    .checkout-grid { display: grid; grid-template-columns: 3fr 2fr; gap: 40px; margin: 30px 0; }
    .checkout-form { background: #fff; border-radius: 28px; padding: 32px; border: 1px solid #f0ede8; }
    .checkout-form .step { margin-bottom: 28px; }
    .checkout-form .step h3 { font-weight: 600; margin-bottom: 12px; font-size: 1.1rem; }
    .form-group { margin-bottom: 16px; }
    .form-group label { display: block; font-weight: 500; font-size: 0.85rem; margin-bottom: 4px; color: #333; }
    .form-group input, .form-group select { 
      width: 100%; padding: 12px 16px; border: 1px solid #e0ddd8; border-radius: 12px; 
      font-size: 0.95rem; background: #faf8f6; outline: none; transition: 0.2s; 
      font-family: inherit;
    }
    .form-group input:focus { border-color: #b8915c; background: #fff; }
    .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
    
    .order-summary { 
      background: #fff; 
      border-radius: 28px; 
      padding: 28px 24px; 
      border: 1px solid #f0ede8; 
      height: fit-content;
      position: sticky;
      top: 20px;
    }
    .order-summary h3 { font-size: 1.2rem; margin-bottom: 16px; }
    .order-summary .item { 
      display: flex; 
      justify-content: space-between; 
      padding: 8px 0; 
      border-bottom: 1px solid #f0ede8;
      font-size: 0.9rem;
    }
    .order-summary .item:last-child { border-bottom: none; }
    .order-summary .item .item-name { flex: 1; }
    .order-summary .item .item-price { font-weight: 500; }
    .order-summary .row { 
      display: flex; 
      justify-content: space-between; 
      padding: 8px 0; 
      color: #555; 
      font-size: 0.95rem;
    }
    .order-summary .row.total { 
      font-weight: 700; 
      font-size: 1.2rem; 
      color: #1c1c1c; 
      border-top: 1px solid #eee; 
      padding-top: 16px; 
      margin-top: 8px; 
    }
    .order-summary .row .discount { color: #2ecc71; }
    
    .btn-place-order { 
      width: 100%; 
      background: #b8915c; 
      color: #fff; 
      padding: 14px; 
      border: none; 
      border-radius: 60px; 
      font-weight: 600; 
      font-size: 1rem; 
      cursor: pointer; 
      transition: 0.2s; 
      margin-top: 16px;
    }
    .btn-place-order:hover { background: #1c1c1c; }
    .btn-place-order:disabled {
      opacity: 0.5;
      cursor: not-allowed;
    }

    .empty-checkout {
      text-align: center;
      padding: 60px 20px;
      color: #999;
    }
    .empty-checkout i { font-size: 4rem; display: block; margin-bottom: 16px; color: #ddd; }
    .empty-checkout h3 { font-size: 1.4rem; color: #555; margin-bottom: 8px; }
    .empty-checkout .btn-shop { 
      display: inline-block; 
      background: #1c1c1c; 
      color: #fff; 
      padding: 12px 36px; 
      border-radius: 60px; 
      font-weight: 600; 
      margin-top: 16px;
      transition: 0.2s;
    }
    .empty-checkout .btn-shop:hover { background: #b8915c; }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }

    @media (max-width: 768px) {
      .checkout-grid { grid-template-columns: 1fr; }
      .search-box { flex: 1 1 100%; }
      .form-row { grid-template-columns: 1fr; }
      .order-summary { position: static; }
    }
  </style>
  
  <%
Register user1 = (Register)session.getAttribute("user");

if(user1 == null){
    response.sendRedirect("login");
    return;
}
%>

<%
List<Cart> cartList = (List<Cart>) request.getAttribute("cartList");
List<Product> productList = (List<Product>) request.getAttribute("productList");
%>
</head>
<body>
  <div class="top-bar">
    <div class="container">
      <div><i class="fas fa-truck"></i> Free shipping over ₹750</div>
      
    </div>
  </div>
  <header class="main-header">
    <div class="container">
      <div class="logo">Vogue<span>Street</span></div>
      <div style="font-size:0.9rem; color:#777;"><i class="fas fa-lock"></i> Secure checkout</div>
    </div>
  </header>
  
  <main class="container">
    <div class="page-header"><h1>Checkout</h1></div>
    
    <div class="checkout-grid" id="checkoutGrid">
<div class="checkout-form">

    <form id="checkoutForm"
          action="placeorder"
          method="post">

        <div class="step">

            <h3>
                <span style="background:#b8915c; color:#fff; border-radius:50%; width:24px; height:24px; display:inline-block; text-align:center; line-height:24px; font-size:0.8rem; margin-right:8px;">
                    1
                </span>
                Shipping Address
            </h3>

            <div class="form-group">
                <label>Full name</label>
                <input type="text"
                       name="fullName"
                       value="<%=user1.getFullName()%>"
                       required>
            </div>

            <div class="form-group">
                <label>Email address</label>
                <input type="email"
                       name="email"
                       value="<%=user1.getEmail()%>"
                       required>
            </div>

            <div class="form-group">
                <label>Phone number</label>
                <input type="text"
                       name="mobile"
                       value="<%=user1.getMobile()%>"
                       required>
            </div>

            <div class="form-group">
                <label>Address</label>
                <input type="text"
                       name="address"
                       value="<%=user1.getAddress()%>"
                       required>
            </div>

            <div class="form-row">

                <div class="form-group">
                    <label>City</label>
                    <input type="text"
                           id="city"
                           name="city"
                           required>
                </div>

                <div class="form-group">
                    <label>ZIP Code</label>
                    <input type="text"
                           id="zip"
                           name="zip"
                           required>
                </div>

            </div>

        </div>

        <div class="step">

            <h3>Payment Method</h3>

            <label>
                <input type="radio"
                       name="paymentMethod"
                       value="COD"
                       checked>

                Cash On Delivery
            </label>

            <br><br>

            <label>
                <input type="radio"
                       name="paymentMethod"
                       value="RAZORPAY">

                Razorpay
            </label>

        </div>

        <button type="submit"
                class="btn-place-order"
                id="placeOrderBtn">

            <i class="fas fa-check"></i>
            Place Order

        </button>

    </form>

</div>
      

      <div class="order-summary" id="orderSummary">
      	
      	<%
double subtotal = 0;

for(int i=0;i<cartList.size();i++){

    Cart c = cartList.get(i);
    Product p = productList.get(i);

    subtotal += p.getPrice() * c.getQuantity();
%>
      	
        <h3>Order Summary</h3>
        <div id="orderItems">
				
				
				
				
				
				<div class="item">

    <span class="item-name">
        <%= p.getName() %> × <%= c.getQuantity() %>
    </span>

    <span class="item-price">
        ₹ <%= String.format("%.2f", p.getPrice() * c.getQuantity()) %>
    </span>

</div>

<%
}
%>

<%
double shipping = subtotal > 750 ? 0 : 99;
double tax = subtotal * 0.08;
double discount = subtotal > 5000 ? subtotal * 0.05 : 0;
double total = subtotal + shipping + tax - discount;
%>

</div>

				
				
        
        <div class="row">
    <span>Subtotal</span>
    <span>₹ <%= String.format("%.2f", subtotal) %></span>
</div>

<div class="row">
    <span>Shipping</span>
    <span>₹ <%= String.format("%.2f", shipping) %></span>
</div>

<div class="row">
    <span>Tax (GST 8%)</span>
    <span>₹ <%= String.format("%.2f", tax) %></span>
</div>

<div class="row">
    <span>Discount</span>
    <span>- ₹ <%= String.format("%.2f", discount) %></span>
</div>

<div class="row total">
    <span>Total</span>
    <span>₹ <%= String.format("%.2f", total) %></span>
</div>
        <div style="margin-top:16px; font-size:0.8rem; color:#777; text-align:center;">
          <i class="fas fa-lock"></i> Your payment is secure
        </div>
      </div>
    </div>
  </main>

  <%@ include file="footer.jsp" %>
  <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
  
  <script>

document.getElementById("checkoutForm").addEventListener("submit", function(e){

    var payment =
    document.querySelector('input[name="paymentMethod"]:checked').value;

    // Cash On Delivery
    if(payment === "COD"){
        return true;
    }

    // Razorpay
    e.preventDefault();

    fetch("createRazorpayOrder?amount=<%= total %>")
    .then(response => response.json())
    .then(data => {

        var options = {

            key: "rzp_test_Rdd2oRu7rzNm1m",

            amount: data.amount,

            currency: "INR",

            name: "VogueStreet",

            description: "Product Purchase",

            order_id: data.id,

            handler: function (response) {

                // Payment successful
                document.getElementById("checkoutForm").submit();

            },

            theme: {
                color: "#b8915c"
            }

        };

        var rzp = new Razorpay(options);

        rzp.open();

    });

});

</script>
</body>
</html>