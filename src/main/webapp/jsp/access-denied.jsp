<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Access Denied</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; display: flex; flex-direction: column; min-height: 100vh; align-items: center; justify-content: center; }
    a { text-decoration: none; color: inherit; }
    .container { max-width: 600px; margin: 0 auto; padding: 0 24px; text-align: center; }
    .error-card { background: #fff; border-radius: 32px; padding: 48px 40px; box-shadow: 0 8px 40px rgba(0,0,0,0.06); border: 1px solid #f0ede8; }
    .error-card .icon { font-size: 5rem; color: #e74c3c; margin-bottom: 16px; }
    .error-card h1 { font-size: 3rem; font-weight: 700; }
    .error-card h2 { font-size: 1.8rem; font-weight: 600; margin-bottom: 8px; }
    .error-card p { color: #777; margin-bottom: 24px; }
    .btn-primary { display: inline-block; background: #1c1c1c; color: #fff; padding: 14px 40px; border-radius: 60px; font-weight: 600; transition: 0.2s; }
    .btn-primary:hover { background: #b8915c; }
    .logo { font-size: 1.9rem; font-weight: 700; letter-spacing: -0.5px; display: inline-block; margin-bottom: 8px; }
    .logo span { color: #b8915c; }
  </style>
</head>
<body>
  <div class="container">
    <div class="error-card">
      <div class="logo">Vogue<span>Street</span></div>
      <div class="icon"><i class="fas fa-lock"></i></div>
      <h1>Access Denied</h1>
      <h2>You don't have permission</h2>
      <p>You need to log in or contact support to access this page.</p>
      <a href="login" class="btn-primary"><i class="fas fa-sign-in-alt"></i> Login</a>
      <a href="index" style="display: block; margin-top: 12px; color: #777;">Back to Home</a>
    </div>
  </div>
</body>
</html>