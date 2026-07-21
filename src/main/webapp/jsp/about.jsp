<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · About</title>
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
    .about-content { background: #fff; border-radius: 28px; padding: 40px; border: 1px solid #f0ede8; }
    .about-content h2 { margin: 20px 0 12px; }
    .about-content p { color: #555; line-height: 1.8; margin-bottom: 12px; }
    .about-content .values { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 24px; margin: 30px 0; }
    .about-content .values .value { text-align: center; padding: 20px; background: #f7f5f2; border-radius: 16px; }
    .about-content .values .value i { font-size: 2rem; color: #b8915c; margin-bottom: 8px; }
    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }
    @media (max-width: 768px) { .search-box { flex: 1 1 100%; } }
  </style>
</head>
<body>





  <%@ include file="header.jsp" %>
  <main class="container">
    <div class="page-header"><h1>About VogueStreet</h1></div>
    <div class="about-content">
      <h2>Our Story</h2>
      <p>VogueStreet was founded in 2020 with a simple mission: to bring premium fashion to every wardrobe. We believe that style is a form of self-expression, and everyone deserves to feel confident in what they wear.</p>
      <p>From our curated collections to our commitment to sustainable practices, we're dedicated to delivering quality, comfort, and elegance.</p>
      <div class="values">
        <div class="value"><i class="fas fa-leaf"></i><h4>Sustainable</h4><p style="font-size:0.85rem;">Ethically sourced materials</p></div>
        <div class="value"><i class="fas fa-award"></i><h4>Premium Quality</h4><p style="font-size:0.85rem;">Crafted with care</p></div>
        <div class="value"><i class="fas fa-heart"></i><h4>For Everyone</h4><p style="font-size:0.85rem;">Inclusive styles for all</p></div>
      </div>
      <p><a href="contact" style="color:#b8915c;">Get in touch</a> – we'd love to hear from you.</p>
    </div>
  </main>
 <%@ include file="footer.jsp" %>
</body>
</html>