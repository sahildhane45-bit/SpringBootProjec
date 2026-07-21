<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Order Details</title>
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
    .order-detail-card { background: #fff; border-radius: 28px; padding: 32px; border: 1px solid #f0ede8; }
    .order-detail-card .order-header { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 12px; border-bottom: 1px solid #f0ede8; padding-bottom: 16px; margin-bottom: 16px; }
    .order-detail-card .order-header .status { padding: 4px 16px; border-radius: 60px; font-size: 0.85rem; font-weight: 600; background: #d4edda; color: #155724; }
    .tracking { margin: 20px 0; }
    .tracking .step { display: flex; align-items: center; gap: 16px; padding: 10px 0; border-left: 3px solid #e0ddd8; padding-left: 20px; margin-left: 10px; }
    .tracking .step.active { border-left-color: #b8915c; }
    .tracking .step .circle { width: 16px; height: 16px; border-radius: 50%; background: #e0ddd8; margin-left: -24px; }
    .tracking .step.active .circle { background: #b8915c; }
    .product-list { margin: 20px 0; }
    .product-list .item { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #f0ede8; }
    .btn-back { display: inline-block; margin-top: 20px; color: #777; }
    .btn-back:hover { color: #1c1c1c; }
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
      <div><i class="fas fa-truck"></i> Free shipping over ₹750</div>
      <div><a href="login"><i class="far fa-user"></i> Sign in</a></div>
    </div>
  </div>
  <header class="main-header">
    <div class="container">
      <div class="logo">Vogue<span>Street</span></div>
      <div class="nav-icons">
        <a href="cart"><i class="fas fa-shopping-bag"></i></a>
        <a href="profile"><i class="far fa-user-circle"></i></a>
      </div>
    </div>
  </header>
  <main class="container">
    <div class="page-header"><h1>Order Details</h1></div>
    <div class="order-detail-card">
      <div class="order-header">
        <div><strong>Order #VS-2026-0042</strong><br /><span style="color:#777; font-size:0.9rem;">Placed on 15 June 2026</span></div>
        <div><span class="status">Delivered</span></div>
      </div>
      <div class="tracking">
        <h3>Tracking</h3>
        <div class="step active"><div class="circle"></div> Order confirmed</div>
        <div class="step active"><div class="circle"></div> Shipped</div>
        <div class="step active"><div class="circle"></div> Out for delivery</div>
        <div class="step active"><div class="circle"></div> Delivered on 18 June 2026</div>
      </div>
      <div class="product-list">
        <h3>Items</h3>
        <div class="item"><span>Cotton Crew Tee ×1</span><span>₹ 2,199</span></div>
        <div class="item"><span>Leather Sneakers ×1</span><span>₹ 6,299</span></div>
        <div class="item"><span>Chronograph Watch ×1</span><span>₹ 12,499</span></div>
        <div class="item" style="font-weight:700; border-bottom:none;"><span>Total</span><span>₹ 22,887</span></div>
      </div>
      <div style="margin-top:16px;"><strong>Shipping Address</strong><br />John Doe, 123, Fashion Street, Mumbai, 400001</div>
      <a href="my-orders" class="btn-back"><i class="fas fa-arrow-left"></i> Back to orders</a>
    </div>
  </main>
  <%@ include file="footer.jsp" %>
</body>
</html>