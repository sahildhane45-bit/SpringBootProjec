<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         isELIgnored="true"%>
         
<%@ page import="java.util.List" %>
<%@ page import="com.voguestreet.bean.Order" %>
<%@ page import="com.voguestreet.bean.OrderItem" %>
<%@ page import="com.voguestreet.bean.Product" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · My Orders</title>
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
    .order-list { background: #fff; border-radius: 28px; padding: 24px; border: 1px solid #f0ede8; }
    .order-item { display: flex; justify-content: space-between; align-items: center; padding: 16px 0; border-bottom: 1px solid #f0ede8; flex-wrap: wrap; gap: 12px; }
    .order-item:last-child { border-bottom: none; }
    .order-item .order-info h4 { font-weight: 600; }
    .order-item .order-info .date { color: #777; font-size: 0.85rem; }
    .order-item .order-status .status { padding: 4px 16px; border-radius: 60px; font-size: 0.8rem; font-weight: 600; display: inline-block; }
    .status.delivered { background: #d4edda; color: #155724; }
    .status.shipped { background: #cce5ff; color: #004085; }
    .status.processing { background: #fff3cd; color: #856404; }
    .order-item .order-total { font-weight: 700; font-size: 1.1rem; }
    .btn-view { background: #f2efea; border: none; padding: 6px 20px; border-radius: 60px; cursor: pointer; font-weight: 500; transition: 0.2s; }
    .btn-view:hover { background: #b8915c; color: #fff; }
    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }
    @media (max-width: 768px) { .search-box { flex: 1 1 100%; } .order-item { flex-direction: column; align-items: flex-start; } }
  </style>
</head>
<body>
  <%@ include file="header.jsp" %>
  <main class="container">
    <div class="page-header"><h1>My Orders</h1></div>
		<%
		List<Order> orderList = (List<Order>)request.getAttribute("orderList");
		List<OrderItem> orderItemList = (List<OrderItem>)request.getAttribute("orderItemList");
		List<Product> productList = (List<Product>)request.getAttribute("productList");
		%>
		
		<div class="order-list">
		
		<%
		if(orderItemList==null || orderItemList.isEmpty()){
		%>
		
		<h2 style="text-align:center;padding:40px;">
		    No Orders Found
		</h2>
		
		<%
		}else{
		
		for(int i=0;i<orderItemList.size();i++){
		
		    OrderItem item = orderItemList.get(i);
		    Product product = productList.get(i);
		
		    Order order = null;
		
		    for(Order o : orderList){
		        if(o.getId().equals(item.getOrderId())){
		            order = o;
		            break;
		        }
		    }
		
		    if(order==null){
		        continue;
		    }
		%>
		
		<div class="order-item">
		
		    <div class="order-info"
		         style="display:flex;align-items:center;gap:18px;">
		
		        <a href="product-details?id=<%= product.getId() %>">
		
		            <img src="<%= product.getImage() %>"
		                 style="width:90px;
		                        height:110px;
		                        object-fit:cover;
		                        border-radius:12px;">
		
		        </a>
		
		        <div>
		
		            <h4><%= product.getName() %></h4>
		
		            <div class="date">
		                Size : <%= item.getSize() %>
		            </div>
		
		            <div class="date">
		                Qty : <%= item.getQuantity() %>
		            </div>
		
		            <div class="date">
		                Ordered :
		                <%= order.getOrderDate() %>
		            </div>
		
		        </div>
		
		    </div>
		
		    <div class="order-status">
		
		<%
		if(order.getStatus().equalsIgnoreCase("Delivered")){
		%>
		
		<span class="status delivered">
		    Delivered
		</span>
		
		<%
		}else if(order.getStatus().equalsIgnoreCase("Shipped")){
		%>
		
		<span class="status shipped">
		    Shipped
		</span>
		
		<%
		}else{
		%>
		
		<span class="status processing">
		    <%= order.getStatus() %>
		</span>
		
		<%
		}
		%>
		
		    </div>
		
		    <div class="order-total">
		
		        ₹ <%= order.getSubtotal() %>
		
		    </div>
		
		    <a href="product-details?id=<%= product.getId() %>"
		       class="btn-view">
		
		        View Product
		
		    </a>
		
		</div>
		
		<%
		}
		}
		%>
		
		</div>
  </main>
  <%@ include file="footer.jsp" %>
</body>
</html>