<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>

<%@ page import="java.util.List" %>
<%@ page import="com.voguestreet.bean.Cart" %>
<%@ page import="com.voguestreet.bean.Product" %>
<%@ page import="com.voguestreet.dao.ProductDao" %>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils" %>

<%
List<Cart> cartList = (List<Cart>)request.getAttribute("cartList");

ProductDao productDao = WebApplicationContextUtils.getRequiredWebApplicationContext(application).getBean(ProductDao.class);
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Cart</title>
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
    .search-box { display: flex; flex: 1 1 300px; max-width: 520px; background: #f2efea; border-radius: 60px; padding: 4px 4px 4px 20px; align-items: center; }
    .search-box input { border: none; background: transparent; padding: 11px 0; width: 100%; outline: none; font-size: 0.9rem; }
    .search-box button { background: #1c1c1c; border: none; color: #fff; padding: 10px 26px; border-radius: 60px; cursor: pointer; font-weight: 600; font-size: 0.85rem; transition: 0.2s; }
    .search-box button:hover { background: #b8915c; }
    .nav-icons { display: flex; align-items: center; gap: 22px; font-size: 1.2rem; }
    .nav-icons a { position: relative; color: #1c1c1c; }
    .nav-icons a:hover { color: #b8915c; }
    .nav-icons .cart-badge { position: absolute; top: -10px; right: -12px; background: #b8915c; color: #fff; font-size: 0.6rem; font-weight: 700; padding: 2px 7px; border-radius: 30px; }
    .category-bar { background: #fff; border-bottom: 1px solid #f0ede8; padding: 8px 0; }
    .category-bar ul { display: flex; flex-wrap: wrap; gap: 28px; font-weight: 500; font-size: 0.85rem; }
    .category-bar ul li a { color: #2c2c2c; padding: 6px 0; border-bottom: 2px solid transparent; transition: 0.2s; }
    .category-bar ul li a:hover { border-bottom-color: #b8915c; color: #000; }
    .page-header { margin: 30px 0 20px; }
    .page-header h1 { font-size: 2.2rem; font-weight: 700; }

    .cart-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 40px; margin: 30px 0; }
    .cart-items { background: #fff; border-radius: 28px; padding: 24px; border: 1px solid #f0ede8; }
    .cart-item { display: flex; gap: 20px; padding: 16px 0; border-bottom: 1px solid #f0ede8; align-items: center; }
    .cart-item:last-child { border-bottom: none; }
    .cart-item .item-image { 
      width: 80px; 
      height: 80px; 
      background: #f4f1ec; 
      border-radius: 16px; 
      display: flex; 
      align-items: center; 
      justify-content: center; 
      overflow: hidden;
      flex-shrink: 0;
    }
    .cart-item .item-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
    .cart-item .item-details { flex: 1; }
    .cart-item .item-details h4 { font-weight: 600; font-size: 1rem; }
    .cart-item .item-details .brand { font-size: 0.7rem; text-transform: uppercase; letter-spacing: 0.5px; color: #888; }
    .cart-item .item-details .size { font-size: 0.8rem; color: #777; margin-top: 2px; }
    .cart-item .item-details .price { font-weight: 700; color: #1c1c1c; font-size: 1.1rem; margin-top: 4px; }
    .cart-item .item-details .original-price { font-weight: 400; color: #999; font-size: 0.85rem; text-decoration: line-through; margin-left: 8px; }
    .cart-item .item-details .remove { 
      color: #999; font-size: 0.8rem; cursor: pointer; display: inline-block; margin-top: 4px; 
      transition: 0.2s;
    }
    .cart-item .item-details .remove:hover { color: #e74c3c; }
    .cart-item .quantity { 
      display: flex; 
      gap: 4px; 
      align-items: center; 
      border: 1px solid #e0ddd8;
      border-radius: 60px;
      overflow: hidden;
      flex-shrink: 0;
    }
    .cart-item .quantity button { 
      width: 36px; 
      height: 36px; 
      border: none; 
      background: #faf8f6; 
      cursor: pointer; 
      font-weight: 600;
      font-size: 1rem;
      transition: 0.2s;
      font-family: inherit;
    }
    .cart-item .quantity button:hover { background: #f0ede8; }
    .cart-item .quantity span { 
      width: 40px; 
      text-align: center; 
      font-weight: 600;
      font-size: 1rem;
    }
    .cart-item .item-total {
      font-weight: 700;
      font-size: 1.1rem;
      color: #1c1c1c;
      min-width: 80px;
      text-align: right;
      flex-shrink: 0;
    }

    .cart-summary { 
      background: #fff; 
      border-radius: 28px; 
      padding: 28px 24px; 
      border: 1px solid #f0ede8; 
      height: fit-content;
      position: sticky;
      top: 20px;
    }
    .cart-summary h3 { font-size: 1.2rem; margin-bottom: 16px; }
    .cart-summary .row { display: flex; justify-content: space-between; padding: 8px 0; color: #555; }
    .cart-summary .row.total { 
      font-weight: 700; 
      font-size: 1.2rem; 
      color: #1c1c1c; 
      border-top: 1px solid #eee; 
      padding-top: 16px; 
      margin-top: 8px; 
    }
    .cart-summary .row .discount { color: #2ecc71; }
    .btn-checkout { 
      width: 100%; 
      background: #1c1c1c; 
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
    .btn-checkout:hover { background: #b8915c; }
    .btn-checkout:disabled {
      opacity: 0.5;
      cursor: not-allowed;
    }

    .empty-cart {
      text-align: center;
      padding: 60px 20px;
      color: #999;
    }
    .empty-cart i { font-size: 4rem; display: block; margin-bottom: 16px; color: #ddd; }
    .empty-cart h3 { font-size: 1.4rem; color: #555; margin-bottom: 8px; }
    .empty-cart .btn-shop { 
      display: inline-block; 
      background: #1c1c1c; 
      color: #fff; 
      padding: 12px 36px; 
      border-radius: 60px; 
      font-weight: 600; 
      margin-top: 16px;
      transition: 0.2s;
    }
    .empty-cart .btn-shop:hover { background: #b8915c; }

    /* Toast Notification */
    .toast {
      position: fixed;
      bottom: 30px;
      right: 30px;
      background: #1c1c1c;
      color: #fff;
      padding: 16px 28px;
      border-radius: 16px;
      box-shadow: 0 8px 32px rgba(0,0,0,0.2);
      z-index: 999;
      transform: translateY(100px);
      opacity: 0;
      transition: all 0.4s ease;
      display: flex;
      align-items: center;
      gap: 12px;
      font-size: 0.95rem;
    }
    .toast.show { transform: translateY(0); opacity: 1; }
    .toast i { color: #2ecc71; font-size: 1.2rem; }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }

    @media (max-width: 768px) {
      .cart-grid { grid-template-columns: 1fr; }
      .search-box { flex: 1 1 100%; }
      .category-bar ul { gap: 14px; }
      .cart-item { flex-wrap: wrap; }
      .cart-item .item-total { width: 100%; text-align: left; margin-top: 8px; }
      .cart-summary { position: static; }
    }
    @media (max-width: 480px) {
      .cart-item { flex-direction: column; align-items: stretch; text-align: center; }
      .cart-item .item-image { margin: 0 auto; }
      .cart-item .quantity { justify-content: center; }
      .cart-item .item-total { text-align: center; }
    }
  </style>
</head>
<body>
  <%@ include file="header.jsp" %>
  <main class="container">
    <div class="page-header">
      <h1><i class="fas fa-shopping-bag" style="color:#b8915c;"></i> Shopping Cart</h1>
    </div>

    <div class="cart-grid" id="cartGrid">
      <div class="cart-items" id="cartItems">
        <div class="cart-items">

<%
for(Cart c : cartList){

Product p = productDao.findById(c.getProductId()).get();
%>

<div class="cart-item">

    <div class="item-image">
        <img src="<%=p.getImage()%>">
    </div>

    <div class="item-details">
        <div class="brand"><%=p.getBrand()%></div>

        <h4><%=p.getName()%></h4>

        <div class="price">
            ₹ <%=p.getPrice()%>
         </div>
         <a href="removeCart?id=<%=c.getId()%>">
			    <i class="fas fa-trash"></i> Remove
			</a> 
    </div>
    
	
	<a href="decrease?id=<%=c.getId()%>">-</a>
    <div class="quantity">
        <span><%=c.getQuantity()%></span>
    </div>
		
	<a href="increase?id=<%=c.getId()%>">+</a>
    <div class="item-total">
        ₹ <%=p.getPrice()*c.getQuantity()%>
    </div>

</div>

<%
}
%>

</div>
      </div>
      <%
double subtotal = 0;

for(Cart c : cartList){

    Product p = productDao.findById(c.getProductId()).get();

    subtotal += p.getPrice() * c.getQuantity();
}

double shipping = subtotal > 750 ? 0 : 99;
double tax = subtotal * 0.08;
double discount = subtotal > 5000 ? subtotal * 0.05 : 0;
double total = subtotal + shipping + tax - discount;
%>

<div class="cart-summary">

    <h3>Order Summary</h3>

    <div class="row">
        <span>Subtotal</span>
        <span>₹ <%= String.format("%.2f", subtotal) %></span>
    </div>

    <div class="row">
        <span>Shipping</span>
        <span>
            <% if(shipping==0){ %>
                Free
            <% }else{ %>
                ₹ <%= String.format("%.2f", shipping) %>
            <% } %>
        </span>
    </div>

    <div class="row">
        <span>Tax (GST 8%)</span>
        <span>₹ <%= String.format("%.2f", tax) %></span>
    </div>

    <div class="row">
        <span>Discount</span>
        <span class="discount">
            - ₹ <%= String.format("%.2f", discount) %>
        </span>
    </div>

    <div class="row total">
        <span>Total</span>
        <span>₹ <%= String.format("%.2f", total) %></span>
    </div>

		<% if(cartList.size() > 0){ %>

			<form action="checkout" method="get">
			    <button type="submit" class="btn-checkout">
			        Proceed to Checkout
			    </button>
			</form>
			
			<% }else{ %>
			
			<button class="btn-checkout" disabled>
			    Cart is Empty
			</button>
		
		<% } %>
    <a href="products"
       style="display:block;text-align:center;margin-top:12px;color:#777;font-size:0.9rem;">
        Continue Shopping
    </a>

</div>
    </div>
  </main>

  <%@ include file="footer.jsp" %>

  <!-- Toast Notification -->
  <div class="toast" id="toast">
    <i class="fas fa-check-circle"></i>
    <span id="toastMessage">Updated!</span>
  </div>

  <script>

  </script>
</body>
</html>