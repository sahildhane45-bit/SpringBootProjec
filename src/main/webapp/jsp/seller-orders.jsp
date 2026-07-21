<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Seller · Orders</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; }
    .top-bar { background: #0f0f0f; color: #b0b0b0; font-size: 0.75rem; padding: 6px 0; }
    .top-bar .container { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 6px 20px; }
    .top-bar a { color: #b0b0b0; transition: 0.2s; margin: 0 4px; }
    .top-bar a:hover { color: #fff; }
    .main-header { background: #ffffff; box-shadow: 0 1px 8px rgba(0,0,0,0.03); padding: 16px 0; border-bottom: 1px solid #eee; }
    .main-header .container { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 16px; }
    .logo { font-size: 1.9rem; font-weight: 700; letter-spacing: -0.5px; }
    .logo span { color: #b8915c; }
    .seller-nav { background: #fff; border-bottom: 1px solid #f0ede8; padding: 12px 0; }
    .seller-nav ul { display: flex; flex-wrap: wrap; gap: 28px; font-weight: 500; font-size: 0.9rem; }
    .seller-nav ul li a { color: #2c2c2c; padding: 6px 0; border-bottom: 2px solid transparent; transition: 0.2s; }
    .seller-nav ul li a:hover { border-bottom-color: #b8915c; color: #000; }
    .page-header { margin: 30px 0 20px; }
    .page-header h1 { font-size: 2rem; font-weight: 700; }
    .order-table { background: #fff; border-radius: 28px; padding: 24px; border: 1px solid #f0ede8; overflow-x: auto; }
    .order-table table { width: 100%; border-collapse: collapse; }
    .order-table th { text-align: left; padding: 12px 8px; border-bottom: 2px solid #f0ede8; font-weight: 600; }
    .order-table td { padding: 12px 8px; border-bottom: 1px solid #f0ede8; }
    .status { padding: 4px 12px; border-radius: 60px; font-size: 0.75rem; font-weight: 600; display: inline-block; }
    .status.pending { background: #fff3cd; color: #856404; }
    .status.shipped { background: #cce5ff; color: #004085; }
    .status.delivered { background: #d4edda; color: #155724; }
    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }
  </style>
</head>
<body>
  <div class="top-bar">
    <div class="container">
      <div><i class="fas fa-store"></i> Seller Center</div>
      <div><a href="../index"><i class="fas fa-home"></i> Store</a></div>
    </div>
  </div>
  <header class="main-header">
    <div class="container">
      <div class="logo">Vogue<span>Street</span> <span style="font-size:0.7rem; background:#b8915c; color:#fff; padding:2px 12px; border-radius:20px;">Seller</span></div>
    </div>
  </header>
  <nav class="seller-nav">
    <div class="container">
      <ul>
        <li><a href="dashboard">Dashboard</a></li>
        <li><a href="products">Products</a></li>
        <li><a href="orders">Orders</a></li>
        <li><a href="inventory">Inventory</a></li>
        <li><a href="earnings">Earnings</a></li>
      </ul>
    </div>
  </nav>
  <main class="container">
    <div class="page-header"><h1>Manage Orders</h1></div>
    <div class="order-table">
      <table>
        <thead><tr><th>Order #</th><th>Customer</th><th>Amount</th><th>Status</th><th>Date</th><th>Action</th></tr></thead>
        <tbody>
          <tr><td>#VS-0042</td><td>John Doe</td><td>₹ 22,887</td><td><span class="status delivered">Delivered</span></td><td>15 Jun</td><td><a href="#" style="color:#b8915c;">View</a></td></tr>
          <tr><td>#VS-0038</td><td>Jane Smith</td><td>₹ 8,499</td><td><span class="status shipped">Shipped</span></td><td>10 Jun</td><td><a href="#" style="color:#b8915c;">View</a></td></tr>
          <tr><td>#VS-0029</td><td>Raj Kumar</td><td>₹ 15,299</td><td><span class="status pending">Processing</span></td><td>28 May</td><td><a href="#" style="color:#b8915c;">View</a></td></tr>
        </tbody>
      </table>
    </div>
  </main>
  <%@ include file="footer.jsp" %>
</body>
</html>