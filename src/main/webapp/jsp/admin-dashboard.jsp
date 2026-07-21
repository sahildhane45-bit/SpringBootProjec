<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · Dashboard</title>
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
      transition: 0.3s;
    }
    .sidebar .logo {
      font-size: 1.5rem;
      font-weight: 700;
      color: #fff;
      padding: 0 24px 30px 24px;
      border-bottom: 1px solid #333;
      margin-bottom: 20px;
    }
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
    .sidebar .nav-item.active {
      background: #2a2a2a;
      color: #b8915c;
      border-left-color: #b8915c;
    }
    .sidebar .nav-item i { width: 20px; font-size: 1.1rem; }
    .sidebar .nav-item span { font-size: 0.9rem; font-weight: 500; }

    .main-content {
      margin-left: 260px;
      flex: 1;
      padding: 24px 32px;
    }
    .top-bar {
      background: #fff;
      padding: 16px 24px;
      border-radius: 16px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 28px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.04);
      border: 1px solid #f0ede8;
    }
    .top-bar h2 { font-size: 1.4rem; font-weight: 600; }
    .top-bar .admin-info { display: flex; align-items: center; gap: 16px; }
    .top-bar .admin-info span { font-size: 0.9rem; color: #777; }
    .top-bar .admin-info .avatar {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      background: #b8915c;
      color: #fff;
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: 600;
    }
    
    .revenue{
    font-size:1.4rem;
    overflow-wrap:anywhere;
	}

    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 20px;
      margin-bottom: 30px;
    }
    .stat-card {
      background: #fff;
      padding: 24px;
      border-radius: 20px;
      border: 1px solid #f0ede8;
      transition: 0.2s;
    }
    .stat-card:hover { box-shadow: 0 8px 24px rgba(0,0,0,0.06); }
    .stat-card .icon { font-size: 1.8rem; color: #b8915c; margin-bottom: 8px; }
    .stat-card h3 { font-size: 0.8rem; color: #777; font-weight: 500; text-transform: uppercase; letter-spacing: 0.5px; }
    .stat-card .number { font-size: 2rem; font-weight: 700; margin: 4px 0 8px; }
    .stat-card .change { font-size: 0.8rem; color: #2ecc71; font-weight: 500; }

    .reports-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap: 24px;
      margin-top: 10px;
    }
    .report-card {
      background: #fff;
      border-radius: 20px;
      padding: 24px;
      border: 1px solid #f0ede8;
      transition: 0.2s;
    }
    .report-card:hover { box-shadow: 0 8px 24px rgba(0,0,0,0.06); }
    .report-card .report-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 16px;
    }
    .report-card .report-header h4 { font-size: 1rem; font-weight: 600; }
    .report-card .report-header .badge {
      background: #f2efea;
      padding: 4px 12px;
      border-radius: 60px;
      font-size: 0.7rem;
      font-weight: 600;
      color: #555;
    }
    .report-card .report-value { font-size: 1.8rem; font-weight: 700; margin-bottom: 4px; }
    .report-card .report-detail { color: #777; font-size: 0.85rem; }
    .report-card .progress-bar {
      margin-top: 12px;
      height: 6px;
      background: #f2efea;
      border-radius: 10px;
      overflow: hidden;
    }
    .report-card .progress-bar .fill {
      height: 100%;
      background: #b8915c;
      border-radius: 10px;
      transition: 0.6s;
    }
    .report-card .progress-bar .fill.green { background: #2ecc71; }
    .report-card .progress-bar .fill.blue { background: #3498db; }
    .report-card .progress-bar .fill.purple { background: #9b59b6; }
    .report-card .progress-bar .fill.orange { background: #e67e22; }
    .report-card .progress-bar .fill.red { background: #e74c3c; }
    .report-card .progress-bar .fill.pink { background: #e84393; }
    .report-card .progress-bar .fill.teal { background: #00b894; }

    .section-title {
      font-size: 1.2rem;
      font-weight: 600;
      margin: 30px 0 16px;
    }
    .section-subtitle { font-size: 0.9rem; color: #777; font-weight: 400; margin-left: 8px; }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 50px; padding: 32px 0 20px; border-radius: 16px; }
    .footer .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 30px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 12px; font-size: 0.95rem; }
    .footer a { display: block; margin: 4px 0; font-size: 0.8rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 24px; padding-top: 16px; text-align: center; font-size: 0.7rem; color: #666; }

    @media (max-width: 768px) {
      .sidebar { width: 200px; }
      .main-content { margin-left: 200px; padding: 16px; }
      .stats-grid { grid-template-columns: repeat(2, 1fr); }
      .reports-grid { grid-template-columns: 1fr; }
    }
    @media (max-width: 576px) {
      .sidebar { width: 60px; }
      .sidebar .logo { font-size: 0; padding: 0 12px 20px 12px; }
      .sidebar .logo span { font-size: 1.2rem; }
      .sidebar .nav-item span { display: none; }
      .sidebar .nav-item { padding: 14px 18px; justify-content: center; }
      .main-content { margin-left: 60px; padding: 12px; }
      .top-bar { flex-direction: column; align-items: flex-start; gap: 12px; }
      .stats-grid { grid-template-columns: 1fr 1fr; gap: 12px; }
      .stat-card { padding: 16px; }
      .stat-card .number { font-size: 1.4rem; }
    }
  </style>
</head>
<body>
  <div class="admin-wrapper">
  
	  <%@ include file="sidebar.jsp" %>

    <main class="main-content">
      <div class="top-bar">
        <h2><i class="fas fa-chart-pie" style="color:#b8915c;"></i> Admin Dashboard</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> June 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <div class="stats-grid">
        <div class="stat-card">
          <div class="icon"><i class="fas fa-users"></i></div>
          <h3>Total Users</h3>
          <div class="number"> <%=request.getAttribute("totalUsers")%></div>
          <div class="change"><i class="fas fa-arrow-up"></i> 12.5% this month</div>
        </div>
        <div class="stat-card">
          <div class="icon"><i class="fas fa-store-alt"></i></div>
         <h3>Total Categories</h3>

			<div class="number">
			    <%=request.getAttribute("totalCategories")%>
			</div>
          <div class="change"><i class="fas fa-arrow-up"></i> 8.3% this month</div>
        </div>
        <div class="stat-card">
          <div class="icon"><i class="fas fa-box"></i></div>
          <h3>Total Products</h3>
          <div class="number"> <%=request.getAttribute("totalProducts")%></div>
          <div class="change"><i class="fas fa-arrow-up"></i> 5.1% this month</div>
        </div>
        <div class="stat-card">
          <div class="icon"><i class="fas fa-clipboard-list"></i></div>
          <h3>Total Orders</h3>
          <div class="number"> <%=request.getAttribute("totalOrders")%></div>
          <div class="change"><i class="fas fa-arrow-up"></i> 15.7% this month</div>
        </div>
        <div class="stat-card">
          <div class="icon"><i class="fas fa-rupee-sign"></i></div>
          <h3>Total Revenue</h3>
          <div class="number">₹ <%=request.getAttribute("totalRevenue")%></div>
          <div class="change"><i class="fas fa-arrow-up"></i> 22.4% this month</div>
        </div>
      </div>

      <div class="section-title">
        <i class="fas fa-file-alt" style="color:#b8915c;"></i> Reports & Analytics
      </div>
      <div class="reports-grid">
        <div class="report-card">
          <div class="report-header">
            <h4>📧 Contact Us Inquiries</h4>
            <span class="badge">New</span>
          </div>
          <div class="report-value"><%=request.getAttribute("totalContacts")%></div>
          <div class="report-detail"><i class="fas fa-clock" style="color:#e67e22;"></i> <%=request.getAttribute("pendingContacts")%>
         Pending ·
			<%=request.getAttribute("resolvedContacts")%>
			Resolved</div>
          <div style="margin-top:10px; font-size:0.85rem; color:#555;">
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>📩 Today</span><span>3 new</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>⏳ Avg response time</span><span>2.4 hours</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0;">
              <span>✅ Resolution rate</span><span>67%</span>
            </div>
          </div>
          <div class="progress-bar"><div class="fill teal" style="width:67%;"></div></div>
        </div>

        <div class="report-card">

    <div class="report-header">

        <h4>Order Status</h4>

        <span class="badge">Live</span>

    </div>

    <div style="margin-top:15px;">

        <div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid #eee;">

            <span>Processing</span>

            <span>
                <%=request.getAttribute("processingOrders")%>
            </span>

        </div>

        <div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid #eee;">

            <span>Shipped</span>

            <span>
                <%=request.getAttribute("shippedOrders")%>
            </span>

        </div>

        <div style="display:flex;justify-content:space-between;padding:8px 0;border-bottom:1px solid #eee;">

            <span>Delivered</span>

            <span>
                <%=request.getAttribute("deliveredOrders")%>
            </span>

        </div>

        <div style="display:flex;justify-content:space-between;padding:8px 0;">

            <span>Cancelled</span>

            <span>
                <%=request.getAttribute("cancelledOrders")%>
            </span>

        </div>

    </div>

</div>
        <div class="report-card">
          <div class="report-header">
            <h4>Categories

<%=request.getAttribute("totalCategories")%></h4>
            <span class="badge">Pending</span>
          </div>
          <div class="report-value">₹ 1,02,400</div>
          <div class="report-detail"><i class="fas fa-undo-alt" style="color:#e67e22;"></i> 12 requests pending</div>
          <div style="margin-top:10px; font-size:0.85rem; color:#555;">
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>Approved</span><span>₹ 68,200</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>Rejected</span><span>₹ 12,800</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0;">
              <span>Pending review</span><span>₹ 21,400</span>
            </div>
          </div>
          <div class="progress-bar"><div class="fill pink" style="width:66%;"></div></div>
        </div>

        <div class="report-card">
          <div class="report-header">
            <h4>🌐 Website Performance</h4>
            <span class="badge">Live</span>
          </div>
          <div class="report-value">98.7%</div>
          <div class="report-detail"><i class="fas fa-check-circle" style="color:#2ecc71;"></i> Uptime: 99.2% last 30 days</div>
          <div style="margin-top:10px; font-size:0.85rem; color:#555;">
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>⚡ Page load time</span><span>1.8s</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>📱 Mobile score</span><span>92/100</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0;">
              <span>💻 Desktop score</span><span>96/100</span>
            </div>
          </div>
          <div class="progress-bar"><div class="fill green" style="width:98%;"></div></div>
        </div>

        <div class="report-card">
          <div class="report-header">
            <h4><%=request.getAttribute("totalUsers")%></h4>
            <span class="badge">Growth</span>
          </div>
          <div class="report-value">3,847</div>
          <div class="report-detail"><i class="fas fa-arrow-up" style="color:#2ecc71;"></i> 234 new this month</div>
          <div style="margin-top:10px; font-size:0.85rem; color:#555;">
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>📤 Open rate</span><span>42.8%</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>📥 Click rate</span><span>12.3%</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0;">
              <span>🚫 Unsubscribe rate</span><span>1.2%</span>
            </div>
          </div>
          <div class="progress-bar"><div class="fill purple" style="width:42%;"></div></div>
        </div>

        <div class="report-card">
          <div class="report-header">
            <h4>Total Orders :
				<%=request.getAttribute("totalOrders")%>
				
				Revenue :
				₹ <%=request.getAttribute("totalRevenue")%></h4>
            <span class="badge">Avg</span>
          </div>
          <div class="report-value">4.6 ★</div>
          <div class="report-detail"><i class="fas fa-star" style="color:#f1c40f;"></i> 1,284 total reviews</div>
          <div style="margin-top:10px; font-size:0.85rem; color:#555;">
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>5 ★ (Excellent)</span><span>68%</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>4 ★ (Good)</span><span>22%</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0; border-bottom:1px solid #f0ede8;">
              <span>3 ★ (Average)</span><span>6%</span>
            </div>
            <div style="display:flex; justify-content:space-between; padding:4px 0;">
              <span>1-2 ★ (Poor)</span><span>4%</span>
            </div>
          </div>
          <div class="progress-bar">
            <div class="fill green" style="width:68%;"></div>
            <div class="fill blue" style="width:22%; margin-top:4px;"></div>
            <div class="fill orange" style="width:6%; margin-top:4px;"></div>
            <div class="fill red" style="width:4%; margin-top:4px;"></div>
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