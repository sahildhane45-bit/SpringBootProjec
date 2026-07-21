<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.voguestreet.bean.Product" %>

<%
List<Product> products = (List<Product>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Home</title>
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
    .hero { background: #e5ddd4; border-radius: 36px; margin: 30px 0 44px; padding: 52px 48px; display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; background-image: radial-gradient(circle at 80% 30%, #f0e9e0, #dcd2c7); min-height: 240px; }
    .hero h1 { font-size: 2.8rem; font-weight: 700; max-width: 500px; letter-spacing: -0.02em; }
    .hero p { font-size: 1.05rem; color: #2d2d2d; margin: 14px 0 22px; max-width: 420px; }
    .hero .btn-primary { background: #1c1c1c; color: #fff; padding: 14px 38px; border-radius: 60px; font-weight: 600; display: inline-block; transition: 0.2s; }
    .hero .btn-primary:hover { background: #b8915c; }
    .section-head { display: flex; justify-content: space-between; align-items: center; margin: 48px 0 22px; }
    .section-head h2 { font-size: 1.8rem; font-weight: 600; letter-spacing: -0.3px; }
    .section-head a { font-weight: 500; color: #555; font-size: 0.9rem; border-bottom: 1px solid #ccc; cursor: pointer; }
    .section-head a:hover { color: #b8915c; }

    .product-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 28px 24px; }
    .product-card { background: #fff; border-radius: 28px; padding: 20px 16px 22px; transition: 0.25s; border: 1px solid #f0ede8; display: flex; flex-direction: column; }
    .product-card:hover { transform: translateY(-8px); box-shadow: 0 18px 40px rgba(0,0,0,0.04); border-color: #ddd; }
    .product-card .img-box { 
      background: #f4f1ec; 
      border-radius: 20px; 
      height: 200px; 
      display: flex; 
      align-items: center; 
      justify-content: center; 
      overflow: hidden;
    }
    .product-card .img-box img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
    .product-card .brand { font-size: 0.7rem; text-transform: uppercase; letter-spacing: 0.5px; color: #888; margin-top: 12px; }
    .product-card h4 { font-weight: 600; font-size: 1rem; margin-top: 2px; }
    .product-card .price { font-weight: 700; color: #1c1c1c; font-size: 1.2rem; margin: 6px 0 12px; }
    .product-card .price small { font-weight: 400; color: #999; font-size: 0.8rem; margin-left: 8px; text-decoration: line-through; }
    .product-card .actions { display: flex; gap: 10px; margin-top: auto; }
    .product-card .actions button { background: #f2efea; border: none; padding: 10px 0; border-radius: 60px; font-weight: 500; font-size: 0.8rem; cursor: pointer; transition: 0.2s; flex: 1; }
    .product-card .actions button:last-child { background: #1c1c1c; color: #fff; }
    .product-card .actions button:last-child:hover { background: #b8915c; }

    .promo-strip { background: #1c1c1c; color: #eee; border-radius: 40px; padding: 30px 40px; margin: 54px 0 30px; display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; }
    .promo-strip h3 { color: #fff; font-weight: 500; font-size: 1.4rem; }
    .promo-strip h3 span { color: #b8915c; font-weight: 700; }
    .promo-strip .btn-light { background: #fff; color: #1c1c1c; padding: 12px 36px; border-radius: 60px; font-weight: 600; transition: 0.2s; }
    .promo-strip .btn-light:hover { background: #b8915c; color: #fff; }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }

    .toast {
      position: fixed;
      bottom: 30px;
      right: 30px;
      background: #1c1c1c;
      color: #fff;
      padding: 16px 28px;
      border-radius: 16px;
      box-shadow: 0 8px 32px rgba(0,0,0,0.2);
      z-index: 999;
      transform: translateY(100px);
      opacity: 0;
      transition: all 0.4s ease;
      display: flex;
      align-items: center;
      gap: 12px;
      font-size: 0.95rem;
    }
    .toast.show { transform: translateY(0); opacity: 1; }
    .toast i { color: #2ecc71; font-size: 1.2rem; }

    @media (max-width: 1200px) { .product-grid { grid-template-columns: repeat(3, 1fr); } }
    @media (max-width: 900px) { .product-grid { grid-template-columns: repeat(2, 1fr); } }
    @media (max-width: 768px) { 
      .hero { padding: 32px 24px; } 
      .hero h1 { font-size: 2rem; } 
      .search-box { flex: 1 1 100%; } 
      .category-bar ul { gap: 14px; } 
      .promo-strip { flex-direction: column; gap: 18px; text-align: center; } 
    }
    @media (max-width: 600px) { .product-grid { grid-template-columns: 1fr; } }
  </style>
</head>
<body>

<%@ include file="header.jsp" %>

  <main class="container">
    <div class="hero">
      <div>
        <span style="background:#b8915c; color:#fff; padding:4px 16px; border-radius:40px; font-size:0.7rem; font-weight:600;">EDITOR'S PICK</span>
        <h1>Modern elegance, timeless comfort</h1>
        <p>Discover the new season collection – crafted for the confident you.</p>
        <a href="products" class="btn-primary">Shop now →</a>
      </div>
      <div style="font-size:4.5rem; opacity:0.15;">👗</div>
    </div>

    <div class="section-head"><h2>Best Sellers</h2><a href="products">View all →</a></div>
    <div class="product-grid" id="bestSellersGrid">
      
      			

					<%
					int count = 0;
					
					if(products != null){
					
					    for(Product p : products){
					
					        if(count == 4)
					            break;
					
					        count++;
					%>
					
					<div class="product-card">
					
					    <div class="img-box">
					        <img src="<%= p.getImage() %>">
					    </div>
					
					    <div class="brand">
					        <%= p.getBrand() %>
					    </div>
					
					    <h4>
					        <%= p.getName() %>
					    </h4>
					
					    <div class="price">
					
					        ₹ <%= p.getPrice() %>
					
					        <% if(p.getOriginalPrice()!=null){ %>
					
					            <small>₹ <%= p.getOriginalPrice() %></small>
					
					        <% } %>
					
					    </div>
					
					    <div class="actions">
					
					        <button onclick="location.href='product-details?id=<%= p.getId() %>'">
					            Add
					        </button>
					
					        <button onclick="location.href='product-details?id=<%= p.getId() %>'">
					            View
					        </button>
					
					    </div>
					
					</div>
					
					<%
					    }
					}
					%>
				
				</div>
      
    </div>

    <div class="promo-strip"><div><h3>✨ <span>Luxury edit</span> – up to 40% off</h3><p style="margin-top:4px;">On select premium brands. Limited time.</p></div><a href="products" class="btn-light">Explore →</a></div>

    <div class="section-head"><h2>Just In</h2><a href="products">View all →</a></div>
    <div class="product-grid" id="justInGrid">
			
			
					
					<%
					int index = 0;
					
					if(products != null){
					
					    for(Product p : products){
					
					        if(index < 4){
					            index++;
					            continue;
					        }
					
					        if(index == 8)
					            break;
					
					        index++;
					%>
					
					<div class="product-card">
					
					    <div class="img-box">
					        <img src="<%= p.getImage() %>">
					    </div>
					
					    <div class="brand">
					        <%= p.getBrand() %>
					    </div>
					
					    <h4>
					        <%= p.getName() %>
					    </h4>
					
					    <div class="price">
					
					        ₹ <%= p.getPrice() %>
					
					        <% if(p.getOriginalPrice()!=null){ %>
					
					            <small>₹ <%= p.getOriginalPrice() %></small>
					
					        <% } %>
					
					    </div>
					
					    <div class="actions">
					
					        <button onclick="location.href='product-details?id=<%= p.getId() %>'">
					            Add
					        </button>
					
					        <button onclick="location.href='product-details?id=<%= p.getId() %>'">
					            View
					        </button>
					
					    </div>
					
					</div>
					
					<%
					    }
					}
					%>
					
				</div>
			
    </div>
  </main>

  <%@ include file="footer.jsp" %>

  <!-- Toast Notification -->
  <div class="toast" id="toast">
    <i class="fas fa-check-circle"></i>
    <span id="toastMessage">Added to cart!</span>
  </div>

  <script>
       
  </script>
</body>
</html>