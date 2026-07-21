<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Contact</title>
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
    .search-box { display: flex; flex: 1 1 300px; max-width: 520px; background: #f2efea; border-radius: 60px; padding: 4px 4px 4px 20px; align-items: center; }
    .search-box input { border: none; background: transparent; padding: 11px 0; width: 100%; outline: none; font-size: 0.9rem; }
    .search-box button { background: #1c1c1c; border: none; color: #fff; padding: 10px 26px; border-radius: 60px; cursor: pointer; font-weight: 600; font-size: 0.85rem; transition: 0.2s; }
    .search-box button:hover { background: #b8915c; }
    .nav-icons { display: flex; align-items: center; gap: 22px; font-size: 1.2rem; }
    .nav-icons a { position: relative; color: #1c1c1c; }
    .nav-icons a:hover { color: #b8915c; }
    .nav-icons .cart-badge { position: absolute; top: -10px; right: -12px; background: #b8915c; color: #fff; font-size: 0.6rem; font-weight: 700; padding: 2px 7px; border-radius: 30px; }
    .category-bar { background: #fff; border-bottom: 1px solid #f0ede8; padding: 8px 0; }
    .category-bar ul { display: flex; flex-wrap: wrap; gap: 28px; font-weight: 500; font-size: 0.85rem; }
    .category-bar ul li a { color: #2c2c2c; padding: 6px 0; border-bottom: 2px solid transparent; transition: 0.2s; }
    .category-bar ul li a:hover { border-bottom-color: #b8915c; color: #000; }
    .page-header { margin: 30px 0 20px; }
    .page-header h1 { font-size: 2.2rem; font-weight: 700; }
    .contact-grid { display: grid; grid-template-columns: 1fr 2fr; gap: 40px; margin: 30px 0; }
    .contact-info { background: #fff; border-radius: 28px; padding: 32px; border: 1px solid #f0ede8; }
    .contact-info .info-item { margin-bottom: 24px; }
    .contact-info .info-item i { font-size: 1.4rem; color: #b8915c; width: 40px; }
    .contact-form { background: #fff; border-radius: 28px; padding: 32px; border: 1px solid #f0ede8; }
    .contact-form .form-group { margin-bottom: 16px; }
    .contact-form .form-group label { display: block; font-weight: 500; font-size: 0.85rem; margin-bottom: 4px; color: #333; }
    .contact-form .form-group input, .contact-form .form-group textarea { width: 100%; padding: 12px 16px; border: 1px solid #e0ddd8; border-radius: 12px; font-size: 0.95rem; background: #faf8f6; outline: none; font-family: inherit; }
    .contact-form .form-group input:focus, .contact-form .form-group textarea:focus { border-color: #b8915c; background: #fff; }
    .btn-send { background: #1c1c1c; color: #fff; padding: 12px 32px; border: none; border-radius: 60px; font-weight: 600; cursor: pointer; transition: 0.2s; }
    .btn-send:hover { background: #b8915c; }
    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }
    @media (max-width: 768px) { .contact-grid { grid-template-columns: 1fr; } .search-box { flex: 1 1 100%; } }
  </style>
</head>
<body>
  <%@ include file="header.jsp" %>
  <main class="container">
    <div class="page-header"><h1>Contact Us</h1></div>
    <div class="contact-grid">
      <div class="contact-info">
        <div class="info-item"><i class="fas fa-map-marker-alt"></i> <strong>Address</strong><br />123 Fashion Street, Mumbai, India</div>
        <div class="info-item"><i class="fas fa-phone"></i> <strong>Phone</strong><br />+91 98765 43210</div>
        <div class="info-item"><i class="fas fa-envelope"></i> <strong>Email</strong><br />hello@voguestreet.com</div>
        <div class="info-item"><i class="fas fa-clock"></i> <strong>Hours</strong><br />Mon–Sat, 9 AM – 9 PM</div>
      </div>
      <div class="contact-form">
        <form action="contactdata" method="post">
          <div class="form-group"><label>Full name</label><input type="text" name="fullName" /></div>
          <div class="form-group"><label>Email address</label><input type="email" name="email" /></div>
          <div class="form-group"><label>Subject</label><input type="text" name="subject"/></div>
          <div class="form-group"><label>Message</label><textarea rows="4" name="message"></textarea></div>
          <button type="submit" class="btn-send">Send Message</button>
        </form>
      </div>
    </div>
  </main>
  <%@ include file="footer.jsp" %>
</body>
</html>