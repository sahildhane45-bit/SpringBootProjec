<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · Analytics</title>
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

    .analytics-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 24px;
      margin-bottom: 30px;
    }
    .analytics-card {
      background: #fff;
      padding: 24px;
      border-radius: 20px;
      border: 1px solid #f0ede8;
    }
    .analytics-card h3 { font-size: 0.8rem; color: #777; font-weight: 500; text-transform: uppercase; letter-spacing: 0.5px; }
    .analytics-card .value { font-size: 2rem; font-weight: 700; margin: 4px 0 8px; }
    .analytics-card .change { font-size: 0.8rem; color: #2ecc71; font-weight: 500; }
    .analytics-card .change.down { color: #e74c3c; }

    .chart-container {
      background: #fff;
      border-radius: 20px;
      padding: 24px;
      border: 1px solid #f0ede8;
      margin-bottom: 24px;
    }
    .chart-container h4 { font-size: 1rem; font-weight: 600; margin-bottom: 16px; }
    .chart-placeholder {
      height: 200px;
      background: #f7f5f2;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #999;
      font-size: 0.9rem;
    }
    .chart-placeholder i { font-size: 2.5rem; margin-right: 12px; color: #b8915c; }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 40px; padding: 32px 0 20px; border-radius: 16px; }
    .footer .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 30px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 12px; font-size: 0.95rem; }
    .footer a { display: block; margin: 4px 0; font-size: 0.8rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 24px; padding-top: 16px; text-align: center; font-size: 0.7rem; color: #666; }

    @media (max-width: 768px) { .sidebar { width: 200px; } .main-content { margin-left: 200px; padding: 16px; } }
    @media (max-width: 576px) { .sidebar { width: 60px; } .sidebar .logo { font-size: 0; padding: 0 12px 20px 12px; } .sidebar .logo span { font-size: 1.2rem; } .sidebar .nav-item span { display: none; } .sidebar .nav-item { padding: 14px 18px; justify-content: center; } .main-content { margin-left: 60px; padding: 12px; } .analytics-grid { grid-template-columns: 1fr 1fr; } }
  </style>
</head>
<body>
  <div class="admin-wrapper">
    	  <%@ include file="sidebar.jsp" %>

    <main class="main-content">
      <div class="top-bar">
        <h2><i class="fas fa-chart-line" style="color:#b8915c;"></i> Sales Analytics</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> June 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <div class="analytics-grid">
        <div class="analytics-card">
          <h3>Total Revenue</h3>
          <div class="value">₹ <%=request.getAttribute("totalRevenue")%></div>
          <div class="change"><i class="fas fa-arrow-up"></i> 22.4% this month</div>
        </div>
        <div class="analytics-card">
          <h3>Total Orders</h3>
          <div class="value"><%=request.getAttribute("totalOrders")%></div>
          <div class="change"><i class="fas fa-arrow-up"></i> 15.7% this month</div>
        </div>
        <div class="analytics-card">
          <h3>Average Order Value</h3>
          <div class="value">₹ <%=request.getAttribute("averageOrderValue")%></div>
          <div class="change"><i class="fas fa-arrow-up"></i> 3.2% this month</div>
        </div>
        <div class="analytics-card">
          <h3>Total Products</h3>

			<div class="value">
			<%=request.getAttribute("totalProducts")%>
			</div>
			
			<div class="change">
			Available Products
			</div>
        </div>
        <div class="analytics-card">
          <h3>Total Users</h3>

			<div class="value">
			<%=request.getAttribute("totalUsers")%>
			</div>
			
			<div class="change">
			Registered Customers
			</div>
        </div>
      </div>

      <div class="chart-container">
        <h4>📊 Monthly Revenue (2026)</h4>
        <div style="padding:10px;">

		<div style="display:flex;justify-content:space-between;padding:12px 0;border-bottom:1px solid #eee;">
		<span>Total Revenue</span>
		<strong>₹ <%=request.getAttribute("totalRevenue")%></strong>
		</div>
		
		<div style="display:flex;justify-content:space-between;padding:12px 0;border-bottom:1px solid #eee;">
		<span>Total Orders</span>
		<strong><%=request.getAttribute("totalOrders")%></strong>
		</div>
		
		<div style="display:flex;justify-content:space-between;padding:12px 0;">
		<span>Average Order</span>
		<strong>₹ <%=request.getAttribute("averageOrderValue")%></strong>
		</div>
		
		</div>
      </div>

      <div style="display:grid; grid-template-columns: 1fr 1fr; gap:24px;">
        <div class="chart-container">
          <h4>📈 Sales by Category</h4>
          <div style="margin-top:10px;">

			<div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid #eee;">
			<span>Processing</span>
			<strong><%=request.getAttribute("processing")%></strong>
			</div>
			
			<div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid #eee;">
			<span>Shipped</span>
			<strong><%=request.getAttribute("shipped")%></strong>
			</div>
			
			<div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid #eee;">
			<span>Delivered</span>
			<strong><%=request.getAttribute("delivered")%></strong>
			</div>
			
			<div style="display:flex;justify-content:space-between;padding:8px 0;">
			<span>Cancelled</span>
			<strong><%=request.getAttribute("cancelled")%></strong>
			</div>
			
			</div>
        </div>
        <div class="chart-container">
          <h4>👥 Customer Growth</h4>
          <div style="margin-top:10px;">

			<div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid #eee;">
			<span>Total Users</span>
			<strong><%=request.getAttribute("totalUsers")%></strong>
			</div>
			
			<div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid #eee;">
			<span>Total Products</span>
			<strong><%=request.getAttribute("totalProducts")%></strong>
			</div>
			
			<div style="display:flex;justify-content:space-between;padding:8px 0;">
			<span>Total Orders</span>
			<strong><%=request.getAttribute("totalOrders")%></strong>
			</div>
			
			</div>
        </div>
      </div>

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