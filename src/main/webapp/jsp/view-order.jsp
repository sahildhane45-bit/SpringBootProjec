<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>
<%@ page import="java.util.List" %>
<%@ page import="com.voguestreet.bean.Order" %>
<%@ page import="com.voguestreet.bean.OrderItem" %>
<%@ page import="com.voguestreet.bean.Product" %>

<%
Order order = (Order)request.getAttribute("order");
List<OrderItem> itemList =
(List<OrderItem>)request.getAttribute("itemList");
List<Product> productList =
(List<Product>)request.getAttribute("productList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · View Order</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    
    .admin-wrapper { display: flex; min-height: 100vh; }
    .sidebar {
      width: 260px;
      background: #1c1c1c;
      color: #b0b0b0;
      padding: 24px 0;
      position: fixed;
      height: 100vh;
      overflow-y: auto;
      z-index: 100;
    }
    .sidebar .logo { font-size: 1.5rem; font-weight: 700; color: #fff; padding: 0 24px 30px 24px; border-bottom: 1px solid #333; margin-bottom: 20px; }
    .sidebar .logo span { color: #b8915c; }
    .sidebar .nav-item {
      display: flex;
      align-items: center;
      gap: 14px;
      padding: 12px 24px;
      color: #b0b0b0;
      transition: 0.2s;
      cursor: pointer;
      border-left: 3px solid transparent;
    }
    .sidebar .nav-item:hover { background: #2a2a2a; color: #fff; }
    .sidebar .nav-item.active { background: #2a2a2a; color: #b8915c; border-left-color: #b8915c; }
    .sidebar .nav-item i { width: 20px; font-size: 1.1rem; }
    .sidebar .nav-item span { font-size: 0.9rem; font-weight: 500; }

    .main-content { margin-left: 260px; flex: 1; padding: 24px 32px; }
    .top-bar {
      background: #fff;
      padding: 16px 24px;
      border-radius: 16px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 28px;
      border: 1px solid #f0ede8;
    }
    .top-bar h2 { font-size: 1.4rem; font-weight: 600; }
    .top-bar .admin-info { display: flex; align-items: center; gap: 16px; }
    .top-bar .admin-info span { font-size: 0.9rem; color: #777; }
    .top-bar .admin-info .avatar { width: 40px; height: 40px; border-radius: 50%; background: #b8915c; color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 600; }

    .order-container {
      background: #fff;
      border-radius: 20px;
      padding: 28px;
      border: 1px solid #f0ede8;
      max-width: 1000px;
    }
    .order-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 16px;
      margin-bottom: 24px;
      padding-bottom: 16px;
      border-bottom: 1px solid #f0ede8;
    }
    .order-header .order-info h3 {
      font-size: 1.2rem;
      font-weight: 700;
    }
    .order-header .order-info p {
      color: #777;
      font-size: 0.85rem;
    }
    .order-header .order-status .status-badge {
      padding: 6px 20px;
      border-radius: 60px;
      font-size: 0.8rem;
      font-weight: 600;
      display: inline-block;
    }
    .status-badge.delivered { background: #d4edda; color: #155724; }
    .status-badge.shipped { background: #cce5ff; color: #004085; }
    .status-badge.processing { background: #fff3cd; color: #856404; }
    .status-badge.cancelled { background: #f8d7da; color: #721c24; }

    .order-details-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 16px 30px;
      margin-bottom: 24px;
      padding: 16px;
      background: #f7f5f2;
      border-radius: 12px;
    }
    .order-details-grid .detail-item {
      display: flex;
      flex-direction: column;
    }
    .order-details-grid .detail-item .label {
      font-size: 0.7rem;
      text-transform: uppercase;
      color: #999;
      letter-spacing: 0.5px;
      font-weight: 600;
    }
    .order-details-grid .detail-item .value {
      font-weight: 600;
      font-size: 0.95rem;
      margin-top: 2px;
    }

    .table-container {
      overflow-x: auto;
      margin-top: 12px;
    }
    table { width: 100%; border-collapse: collapse; }
    table th {
      text-align: left;
      padding: 12px 10px;
      border-bottom: 2px solid #f0ede8;
      font-weight: 600;
      font-size: 0.8rem;
      color: #555;
      text-transform: uppercase;
      letter-spacing: 0.3px;
    }
    table td {
      padding: 12px 10px;
      border-bottom: 1px solid #f0ede8;
      font-size: 0.9rem;
      vertical-align: middle;
    }
    table tr:last-child td { border-bottom: none; }

    .product-cell {
      display: flex;
      align-items: center;
      gap: 14px;
    }
    .product-cell .product-image {
      width: 60px;
      height: 60px;
      border-radius: 12px;
      overflow: hidden;
      background: #f4f1ec;
      flex-shrink: 0;
    }
    .product-cell .product-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
    .product-cell .product-info .product-name {
      font-weight: 600;
      font-size: 0.9rem;
    }
    .product-cell .product-info .product-brand {
      font-size: 0.7rem;
      color: #888;
      text-transform: uppercase;
    }

    .order-summary {
      margin-top: 20px;
      padding-top: 20px;
      border-top: 1px solid #f0ede8;
      display: flex;
      justify-content: flex-end;
    }
    .order-summary .summary-box {
      width: 300px;
    }
    .order-summary .summary-row {
      display: flex;
      justify-content: space-between;
      padding: 6px 0;
      font-size: 0.9rem;
      color: #555;
    }
    .order-summary .summary-row.total {
      font-weight: 700;
      font-size: 1.1rem;
      color: #1c1c1c;
      border-top: 1px solid #eee;
      padding-top: 12px;
      margin-top: 4px;
    }

    .order-actions {
      display: flex;
      gap: 12px;
      margin-top: 24px;
      padding-top: 20px;
      border-top: 1px solid #f0ede8;
      flex-wrap: wrap;
    }
    .btn-primary {
      background: #b8915c;
      color: #fff;
      padding: 10px 28px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-primary:hover { background: #a07d4a; }
    .btn-secondary {
      background: #f2efea;
      color: #1c1c1c;
      padding: 10px 28px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-secondary:hover { background: #e0ddd8; }
    .btn-success {
      background: #2ecc71;
      color: #fff;
      padding: 10px 28px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-success:hover { background: #27ae60; }
    .btn-danger {
      background: #e74c3c;
      color: #fff;
      padding: 10px 28px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.9rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-danger:hover { background: #c0392b; }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 40px; padding: 32px 0 20px; border-radius: 16px; }
    .footer .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 30px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 12px; font-size: 0.95rem; }
    .footer a { display: block; margin: 4px 0; font-size: 0.8rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 24px; padding-top: 16px; text-align: center; font-size: 0.7rem; color: #666; }

    @media (max-width: 768px) {
      .sidebar { width: 200px; }
      .main-content { margin-left: 200px; padding: 16px; }
      .order-details-grid { grid-template-columns: 1fr; gap: 8px; }
      .order-summary { justify-content: flex-start; }
      .order-summary .summary-box { width: 100%; }
      .order-actions { flex-direction: column; }
      .order-actions .btn-primary,
      .order-actions .btn-secondary,
      .order-actions .btn-success,
      .order-actions .btn-danger { width: 100%; justify-content: center; }
    }
    @media (max-width: 576px) {
      .sidebar { width: 60px; }
      .sidebar .logo { font-size: 0; padding: 0 12px 20px 12px; }
      .sidebar .logo span { font-size: 1.2rem; }
      .sidebar .nav-item span { display: none; }
      .sidebar .nav-item { padding: 14px 18px; justify-content: center; }
      .main-content { margin-left: 60px; padding: 12px; }
      .product-cell { flex-wrap: wrap; }
    }
  </style>
</head>
<body>
  <div class="admin-wrapper">
    <!-- ===== SIDEBAR ===== -->
    <aside class="sidebar">
      <div class="logo">Vogue<span>Street</span></div>
      <nav>
        <a href="admin-dashboard" class="nav-item">
          <i class="fas fa-chart-pie"></i><span>Dashboard</span>
        </a>
        <a href="admin-users" class="nav-item">
          <i class="fas fa-users"></i><span>Users</span>
        </a>
        <a href="admin-sellers" class="nav-item">
          <i class="fas fa-store-alt"></i><span>Sellers</span>
        </a>
        <a href="admin-products" class="nav-item">
          <i class="fas fa-box"></i><span>Products</span>
        </a>
        <a href="admin-categories" class="nav-item">
          <i class="fas fa-tags"></i><span>Categories</span>
        </a>
        <a href="admin-orders" class="nav-item active">
          <i class="fas fa-clipboard-list"></i><span>Orders</span>
        </a>
        <a href="admin-analytics" class="nav-item">
          <i class="fas fa-chart-line"></i><span>Analytics</span>
        </a>
        <a href="admin-contacts" class="nav-item">
          <i class="fas fa-envelope"></i><span>Contacts</span>
        </a>
        <a href="index" class="nav-item" style="margin-top:20px; border-top:1px solid #333; padding-top:16px;">
          <i class="fas fa-sign-out-alt"></i><span>Logout</span>
        </a>
      </nav>
    </aside>

    <!-- ===== MAIN CONTENT ===== -->
    <main class="main-content">
      <!-- ===== TOP BAR ===== -->
      <div class="top-bar">
        <h2><i class="fas fa-eye" style="color:#b8915c;"></i> View Order</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> July 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <!-- ===== ORDER CONTAINER ===== -->
      <div class="order-container">
        <!-- Order Header -->
        <div class="order-header">
          <div class="order-info">
            <h3>Order #VS-<%=order.getId()%></h3>
				<p>
				Placed on
				<%=order.getOrderDate()%>
				</p>
          </div>
          <div class="order-status">
            <span class="status-badge
			<%=order.getStatus().toLowerCase()%>">
			
			<%=order.getStatus()%>
			
			</span>
          </div>
        </div>

        <!-- Order Details -->
        <div class="order-details-grid">

		<div class="detail-item">
		<span class="label">Customer</span>
		<span class="value"><%=order.getFullName()%></span>
		</div>
		
		<div class="detail-item">
		<span class="label">Email</span>
		<span class="value"><%=order.getEmail()%></span>
		</div>
		
		<div class="detail-item">
		<span class="label">Phone</span>
		<span class="value"><%=order.getMobile()%></span>
		</div>
		
		<div class="detail-item">
		<span class="label">Address</span>
		<span class="value">
		
		<%=order.getAddress()%>,
		<%=order.getCity()%>,
		<%=order.getPincode()%>
		
		</span>
		</div>
		
		<div class="detail-item">
		<span class="label">Payment Method</span>
		<span class="value">
		
		<%=order.getPaymentMethod()%>
		
		</span>
		</div>

			<div class="detail-item">
			<span class="label">Status</span>
			
			<span class="value">
			
			<span class="status-badge
			<%=order.getStatus().toLowerCase()%>">
			
			<%=order.getStatus()%>
			
			</span>
			
			</span>
			
			</div>
			
			</div>

        <!-- Order Items Table -->
        <h4 style="margin: 8px 0 12px; font-size: 1rem;">Order Items</h4>
        <div class="table-container">
          <table>
            <thead>
              <tr>
                <th style="min-width: 250px;">Product</th>
                <th>Size</th>
                <th>Qty</th>
                <th>Price</th>
                <th style="text-align: right;">Total</th>
              </tr>
            </thead>
            <tbody>

			<%
			
			for(int i=0;i<itemList.size();i++){
			
			OrderItem item=itemList.get(i);
			
			Product p=productList.get(i);
			
			%>
			
			<tr>
			
			<td>
			
			<div class="product-cell">
			
			<div class="product-image">
			
			<img src="<%=p.getImage()%>">
			
			</div>
			
			<div class="product-info">
			
			<div class="product-name">
			
			<%=p.getName()%>
			
			</div>
			
			<div class="product-brand">
			
			<%=p.getBrand()%>
			
			</div>
			
			</div>
			
			</div>
			
			</td>
			
			<td>
			
			<%=item.getSize()%>
			
			</td>
			
			<td>
			
			<%=item.getQuantity()%>
			
			</td>
			
			<td>
			
			₹ <%=item.getPrice()%>
			
			</td>
			
			<td style="text-align:right;font-weight:600;">
			
			₹ <%=item.getPrice()*item.getQuantity()%>
			
			</td>
			
			</tr>
			
			<%
			
			}
			
			%>
			
			</tbody>
          </table>
        </div>

        <!-- Order Summary -->
        <div class="summary-row">

			<span>Subtotal</span>
			
			<span>
			
			₹ <%=order.getSubtotal()%>
			
			</span>
			
			</div>
			
			<div class="summary-row">
			
			<span>Shipping</span>
			
			<span>
			
			₹ <%=order.getShipping()%>
			
			</span>
			
			</div>
			
			<div class="summary-row">
			
			<span>Tax</span>
			
			<span>
			
			₹ <%=order.getTax()%>
			
			</span>
			
			</div>
			
			<div class="summary-row">
			
			<span>Discount</span>
			
			<span style="color:#2ecc71;">
			
			- ₹ <%=order.getDiscount()%>
			
			</span>
			
			</div>
			
			<div class="summary-row total">
			
			<span>Total</span>
			
			<span>
			
			₹ <%=order.getTotal()%>
			
			</span>
			
			</div>

        <!-- Order Actions -->
        <div class="order-actions">

			<button class="btn-secondary"
			onclick="location.href='admin-orders'">
			
			<i class="fas fa-arrow-left"></i>
			
			Back
			
			</button>
			
			<a href="update-order-status?id=<%=order.getId()%>&status=Shipped">
			
			<button class="btn-primary">
			
			<i class="fas fa-shipping-fast"></i>
			
			Mark Shipped
			
			</button>
			
			</a>
			
			<a href="update-order-status?id=<%=order.getId()%>&status=Delivered">
			
			<button class="btn-success">
			
			<i class="fas fa-check"></i>
			
			Mark Delivered
			
			</button>
			
			</a>
			
			<a href="update-order-status?id=<%=order.getId()%>&status=Cancelled">
			
			<button class="btn-danger">
			
			<i class="fas fa-times"></i>
			
			Cancel Order
			
			</button>
			
			</a>
			
			</div>

      <!-- ===== FOOTER ===== -->
      <footer class="footer">
        <div class="container">
          <div><h5>VogueStreet</h5><a href="about">About us</a><a href="contact">Contact</a></div>
          <div><h5>Customer care</h5><a href="my-orders">My orders</a><a href="wishlist">Wishlist</a><a href="faq">FAQ</a></div>
          <div><h5>Policies</h5><a href="privacy-policy">Privacy</a><a href="terms">Terms</a></div>
          <div><h5>Connect</h5><a href="#"><i class="fab fa-instagram"></i> Instagram</a><a href="#"><i class="fab fa-youtube"></i> YouTube</a></div>
        </div>
        <div class="footer-bottom">&copy; 2026 VogueStreet · Admin Panel</div>
      </footer>
    </main>
  </div>
</body>
</html>