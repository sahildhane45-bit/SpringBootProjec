<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Order Success</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    .container { max-width: 600px; margin: 60px auto; padding: 0 24px; }
    .success-card { background: #fff; border-radius: 32px; padding: 48px 40px; text-align: center; box-shadow: 0 8px 40px rgba(0,0,0,0.06); border: 1px solid #f0ede8; }
    .success-card .icon { font-size: 4rem; color: #2ecc71; margin-bottom: 16px; }
    .success-card h1 { font-size: 2rem; font-weight: 700; margin-bottom: 8px; }
    .success-card p { color: #777; margin-bottom: 8px; }
    .success-card .order-number { background: #f4f1ec; padding: 12px; border-radius: 12px; font-weight: 600; margin: 20px 0; }
    .btn-primary { display: inline-block; background: #1c1c1c; color: #fff; padding: 14px 40px; border-radius: 60px; font-weight: 600; transition: 0.2s; margin: 8px; }
    .btn-primary:hover { background: #b8915c; }
    .btn-outline { display: inline-block; background: transparent; border: 2px solid #1c1c1c; color: #1c1c1c; padding: 12px 36px; border-radius: 60px; font-weight: 600; transition: 0.2s; margin: 8px; }
    .btn-outline:hover { background: #1c1c1c; color: #fff; }
    .top-bar { background: #0f0f0f; color: #b0b0b0; font-size: 0.75rem; padding: 6px 0; }
    .top-bar .container-wide { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: flex; justify-content: space-between; flex-wrap: wrap; gap: 6px 20px; }
    .top-bar a { color: #b0b0b0; transition: 0.2s; margin: 0 4px; }
    .top-bar a:hover { color: #fff; }
    .logo { font-size: 1.9rem; font-weight: 700; letter-spacing: -0.5px; display: inline-block; margin-bottom: 8px; }
    .logo span { color: #b8915c; }
  </style>
</head>
<body>
  <div class="top-bar">
    <div class="container-wide">
      <div><i class="fas fa-truck"></i> Free shipping over ₹750</div>
      <div><a href="login"><i class="far fa-user"></i> Sign in</a></div>
    </div>
  </div>
  <div class="container">
    <div class="success-card">
      <div class="logo">Vogue<span>Street</span></div>
      <div class="icon"><i class="fas fa-check-circle"></i></div>
      <h1>Order Confirmed!</h1>
      <p>Thank you for your purchase. Your order has been placed successfully.</p>
      <div class="order-number">Order #VS-2026-0042</div>
      <p style="font-size:0.9rem;">We've sent a confirmation email to your registered email address.</p>
      <div style="margin-top: 24px;">
        <a href="my-orders" class="btn-primary">View My Orders</a>
        <a href="index" class="btn-outline">Continue Shopping</a>
      </div>
    </div>
  </div>
</body>
</html>