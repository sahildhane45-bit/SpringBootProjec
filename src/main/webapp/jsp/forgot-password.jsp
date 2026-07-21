<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Forgot Password</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    .container { max-width: 480px; margin: 60px auto; padding: 0 24px; }
    .card { background: #fff; border-radius: 32px; padding: 48px 40px; box-shadow: 0 8px 40px rgba(0,0,0,0.06); border: 1px solid #f0ede8; }
    .card h1 { font-size: 2rem; font-weight: 700; margin-bottom: 8px; }
    .card p { color: #777; margin-bottom: 32px; }
    .form-group { margin-bottom: 20px; }
    .form-group label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; color: #333; }
    .form-group input { width: 100%; padding: 14px 18px; border: 1px solid #e0ddd8; border-radius: 16px; font-size: 1rem; background: #faf8f6; transition: 0.2s; outline: none; }
    .form-group input:focus { border-color: #b8915c; background: #fff; }
    .btn-primary { width: 100%; background: #1c1c1c; color: #fff; padding: 14px; border: none; border-radius: 60px; font-weight: 600; font-size: 1rem; cursor: pointer; transition: 0.2s; }
    .btn-primary:hover { background: #b8915c; }
    .footer-text { text-align: center; margin-top: 24px; font-size: 0.9rem; color: #777; }
    .footer-text a { color: #1c1c1c; font-weight: 600; }
    .footer-text a:hover { color: #b8915c; }
    .top-bar { background: #0f0f0f; color: #b0b0b0; font-size: 0.75rem; padding: 6px 0; }
    .top-bar .container-wide { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: flex; justify-content: space-between; flex-wrap: wrap; gap: 6px 20px; }
    .top-bar a { color: #b0b0b0; transition: 0.2s; margin: 0 4px; }
    .top-bar a:hover { color: #fff; }
    .logo { font-size: 1.9rem; font-weight: 700; letter-spacing: -0.5px; display: inline-block; margin-bottom: 8px; }
    .logo span { color: #b8915c; }
    .back-link { display: inline-block; margin-top: 12px; color: #777; font-size: 0.9rem; }
    .back-link:hover { color: #1c1c1c; }
  </style>
</head>
<body>
  <div class="top-bar">
    <div class="container-wide">
      <div><i class="fas fa-truck"></i> Free shipping over ₹750</div>
      <div><a href="login"><i class="far fa-user"></i> Sign in</a> <a href="register">Register</a></div>
    </div>
  </div>
  <div class="container">
    <div class="card">
      <div class="logo">Vogue<span>Street</span></div>
      <h1>Reset password</h1>
      <p>Enter your email and we'll send you a link to reset your password.</p>
     <form action="forgotpassword" method="post">
        <div class="form-group">
          <label>Email address</label>
         <input type="email" name="email" placeholder="you@example.com" required>
        </div>
        <button type="submit" class="btn-primary">Send reset link</button>
      </form>
      <div class="footer-text">
        <p><a href="login">Back to sign in</a></p>
        <a href="index" class="back-link"><i class="fas fa-arrow-left"></i> Back to home</a>
      </div>
    </div>
  </div>
</body>
</html>