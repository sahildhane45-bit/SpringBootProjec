<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Seller · Earnings</title>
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
    .earnings-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin: 20px 0; }
    .earning-card { background: #fff; padding: 24px; border-radius: 20px; border: 1px solid #f0ede8; }
    .earning-card h3 { font-size: 0.85rem; color: #777; font-weight: 500; }
    .earning-card .amount { font-size: 2rem; font-weight: 700; margin: 4px 0; }
    .earning-card .period { font-size: 0.8rem; color: #999; }
    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }
  </style>
</head>
<body>
  <%@ include file="header.jsp" %>
  <main class="container">
    <div class="page-header"><h1>Sales & Revenue</h1></div>
    <div class="earnings-grid">
      <div class="earning-card"><h3>Total Revenue</h3><div class="amount">₹ 1,84,299</div><div class="period">All time</div></div>
      <div class="earning-card"><h3>This Month</h3><div class="amount">₹ 42,500</div><div class="period">June 2026</div></div>
      <div class="earning-card"><h3>This Week</h3><div class="amount">₹ 9,800</div><div class="period">Last 7 days</div></div>
      <div class="earning-card"><h3>Pending Payout</h3><div class="amount">₹ 28,400</div><div class="period">Next payout: 1 Jul</div></div>
    </div>
  </main>
  <%@ include file="footer.jsp" %>
</body>
</html>