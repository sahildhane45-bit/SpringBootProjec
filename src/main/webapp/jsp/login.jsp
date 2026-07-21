<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.voguestreet.bean.Register" %>

<%
response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

if(session.getAttribute("admin") != null){
    response.sendRedirect("admin-dashboard");
    return;
}

if(session.getAttribute("user") != null){
    response.sendRedirect("index");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Login</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    
    /* Container */
    .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; }
    
    /* Top Bar */
    .top-bar { background: #0f0f0f; color: #b0b0b0; font-size: 0.75rem; padding: 6px 0; }
    .top-bar .container { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 6px 20px; }
    .top-bar a { color: #b0b0b0; transition: 0.2s; margin: 0 4px; }
    .top-bar a:hover { color: #fff; }
    
    /* Main Header */
    .main-header { background: #fff; padding: 16px 0; border-bottom: 1px solid #f0ede8; }
    .main-header .container { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 16px; }
    
    .logo { font-size: 1.9rem; font-weight: 700; letter-spacing: -0.5px; }
    .logo span { color: #b8915c; }
    
    .search-box { flex: 1; max-width: 500px; display: flex; gap: 0; }
    .search-box input { flex: 1; padding: 10px 18px; border: 1px solid #e0ddd8; border-radius: 60px 0 0 60px; font-size: 0.9rem; outline: none; background: #faf8f6; }
    .search-box input:focus { border-color: #b8915c; background: #fff; }
    .search-box button { padding: 10px 24px; background: #1c1c1c; color: #fff; border: none; border-radius: 0 60px 60px 0; font-weight: 600; cursor: pointer; transition: 0.2s; }
    .search-box button:hover { background: #b8915c; }
    
    .nav-icons { display: flex; align-items: center; gap: 20px; }
    .nav-icons a { font-size: 1.3rem; color: #1c1c1c; position: relative; }
    .nav-icons a:hover { color: #b8915c; }
    .cart-badge { position: absolute; top: -8px; right: -10px; background: #b8915c; color: #fff; font-size: 0.6rem; padding: 2px 6px; border-radius: 50%; font-weight: 600; }
    
    /* Category Bar */
    .category-bar { background: #fff; border-bottom: 1px solid #f0ede8; padding: 10px 0; }
    .category-bar ul { list-style: none; display: flex; gap: 32px; flex-wrap: wrap; }
    .category-bar ul li a { font-size: 0.85rem; font-weight: 500; color: #555; transition: 0.2s; }
    .category-bar ul li a:hover { color: #b8915c; }
    
    /* Login Card */
    .login-wrapper { max-width: 480px; margin: 60px auto; padding: 0 24px; }
    .login-card { background: #fff; border-radius: 32px; padding: 48px 40px; box-shadow: 0 8px 40px rgba(0,0,0,0.06); border: 1px solid #f0ede8; }
    .login-card h1 { font-size: 2rem; font-weight: 700; margin-bottom: 8px; }
    .login-card p { color: #777; margin-bottom: 32px; }
    .form-group { margin-bottom: 20px; }
    .form-group label { display: block; font-weight: 600; font-size: 0.85rem; margin-bottom: 6px; color: #333; }
    .form-group input { width: 100%; padding: 14px 18px; border: 1px solid #e0ddd8; border-radius: 16px; font-size: 1rem; background: #faf8f6; transition: 0.2s; outline: none; }
    .form-group input:focus { border-color: #b8915c; background: #fff; }
    .btn-primary { width: 100%; background: #1c1c1c; color: #fff; padding: 14px; border: none; border-radius: 60px; font-weight: 600; font-size: 1rem; cursor: pointer; transition: 0.2s; }
    .btn-primary:hover { background: #b8915c; }
    .login-footer { text-align: center; margin-top: 24px; font-size: 0.9rem; color: #777; }
    .login-footer a { color: #1c1c1c; font-weight: 600; }
    .login-footer a:hover { color: #b8915c; }
    .back-link { display: inline-block; margin-top: 12px; color: #777; font-size: 0.9rem; }
    .back-link:hover { color: #1c1c1c; }
    
    /* Footer */
    .footer { background: #0f0f0f; color: #b0b0b0; padding: 48px 0 0; margin-top: 60px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 32px; }
    .footer h5 { color: #fff; font-size: 0.9rem; font-weight: 600; margin-bottom: 12px; }
    .footer a { display: block; color: #b0b0b0; font-size: 0.85rem; margin-bottom: 8px; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; text-align: center; padding: 20px 24px; font-size: 0.8rem; color: #777; margin-top: 32px; }
  </style>
</head>
<body>

  <!-- Top Bar -->
 <%@ include file="header.jsp" %>

  <!-- Login Card -->
  <div class="login-wrapper">
    <div class="login-card">
      <div class="logo" style="margin-bottom: 16px;">Vogue<span>Street</span></div>
      <h1>Welcome back</h1>
      <p>Sign in to access your account and orders.</p>
      <form action="loginuser" method="post">
        <div class="form-group">
          <label>Email address</label>
          <input type="email" placeholder="you@example.com" name="email" required />
        </div>
        <div class="form-group">
          <label>Password</label>
          <input type="password" placeholder="Enter your password" name="password" required />
        </div>
        <div style="text-align:right; margin-bottom:24px;">
          <a href="forgot-password" style="font-size:0.85rem; color:#b8915c;">Forgot password?</a>
        </div>
        <button type="submit" class="btn-primary">Sign in</button>
      </form>
      <div class="login-footer">
        <p>Don't have an account? <a href="register">Create one</a></p>
        <a href="index" class="back-link"><i class="fas fa-arrow-left"></i> Back to home</a>
      </div>
    </div>
  </div>

  <!-- Footer -->
  <%@ include file="footer.jsp" %>

</body>
</html>