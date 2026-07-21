<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="com.voguestreet.bean.Product" %>

<%
Product product = (Product) request.getAttribute("product");

if(product == null){
    out.println("<h2>Product Not Found</h2>");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Product Details</title>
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

    .breadcrumb { margin: 20px 0 10px; font-size: 0.85rem; color: #777; }
    .breadcrumb a { color: #b8915c; }
    .breadcrumb a:hover { text-decoration: underline; }
    .breadcrumb span { color: #999; }

    .product-detail { 
      display: grid; 
      grid-template-columns: 1fr 1fr; 
      gap: 48px; 
      margin: 20px 0 40px; 
      background: #fff;
      border-radius: 28px;
      padding: 40px;
      border: 1px solid #f0ede8;
    }
    .product-detail .image { 
      background: #f4f1ec; 
      border-radius: 24px; 
      height: 500px; 
      display: flex; 
      align-items: center; 
      justify-content: center; 
      overflow: hidden;
    }
    .product-detail .image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
    .product-detail .info { display: flex; flex-direction: column; justify-content: center; }
    .product-detail .info .brand { font-size: 0.85rem; text-transform: uppercase; letter-spacing: 0.5px; color: #888; margin-bottom: 4px; }
    .product-detail .info h1 { font-size: 2.2rem; font-weight: 700; margin-bottom: 8px; }
    .product-detail .info .category-tag { font-size: 0.75rem; color: #b8915c; background: #f7f5f2; padding: 4px 14px; border-radius: 60px; display: inline-block; margin-bottom: 12px; width: fit-content; }
    .product-detail .info .price { font-size: 2.2rem; font-weight: 700; color: #1c1c1c; margin: 8px 0 12px; }
    .product-detail .info .price small { font-weight: 400; color: #999; font-size: 1.2rem; margin-left: 12px; text-decoration: line-through; }
    .product-detail .info .rating { display: flex; align-items: center; gap: 8px; margin-bottom: 12px; }
    .product-detail .info .rating .stars { color: #f1c40f; letter-spacing: 2px; }
    .product-detail .info .rating .count { color: #777; font-size: 0.85rem; }
    .product-detail .info .description { color: #555; margin: 12px 0 20px; line-height: 1.8; }
    .product-detail .info .size-select { display: flex; gap: 10px; margin: 12px 0 16px; flex-wrap: wrap; }
    .product-detail .info .size-select button { padding: 8px 20px; border-radius: 60px; border: 1px solid #e0ddd8; background: #fff; cursor: pointer; font-weight: 500; transition: 0.2s; font-family: inherit; }
    .product-detail .info .size-select button:hover { border-color: #b8915c; background: #f7f5f2; }
    .product-detail .info .size-select button.active { border-color: #b8915c; background: #b8915c; color: #fff; }
    .product-detail .info .quantity-select { display: flex; align-items: center; gap: 12px; margin: 12px 0 20px; }
    .product-detail .info .quantity-select label { font-weight: 500; color: #555; }
    .product-detail .info .quantity-select .qty-control { display: flex; align-items: center; gap: 4px; border: 1px solid #e0ddd8; border-radius: 60px; overflow: hidden; }
    .product-detail .info .quantity-select .qty-control button { width: 40px; height: 40px; border: none; background: #faf8f6; font-size: 1.2rem; cursor: pointer; transition: 0.2s; font-weight: 600; }
    .product-detail .info .quantity-select .qty-control button:hover { background: #f0ede8; }
    .product-detail .info .quantity-select .qty-control span { width: 50px; text-align: center; font-weight: 600; font-size: 1.1rem; }
    .product-detail .info .actions { display: flex; gap: 12px; margin-top: 8px; flex-wrap: wrap; }
    .product-detail .info .actions .btn-primary { background: #1c1c1c; color: #fff; padding: 14px 40px; border: none; border-radius: 60px; font-weight: 600; font-size: 1rem; cursor: pointer; transition: 0.2s; flex: 1; min-width: 160px; }
    .product-detail .info .actions .btn-primary:hover { background: #b8915c; }
    .product-detail .info .actions .btn-wishlist { background: transparent; border: 2px solid #1c1c1c; color: #1c1c1c; padding: 12px 24px; border-radius: 60px; font-weight: 600; cursor: pointer; transition: 0.2s; display: flex; align-items: center; gap: 8px; }
    .product-detail .info .actions .btn-wishlist:hover { background: #1c1c1c; color: #fff; }
    .product-detail .info .actions .btn-wishlist.active { background: #e74c3c; border-color: #e74c3c; color: #fff; }
    .product-detail .info .delivery-info { margin-top: 20px; padding-top: 20px; border-top: 1px solid #f0ede8; display: flex; gap: 30px; flex-wrap: wrap; font-size: 0.9rem; color: #555; }
    .product-detail .info .delivery-info i { color: #b8915c; width: 20px; }

    .section-head { display: flex; justify-content: space-between; align-items: center; margin: 40px 0 22px; }
    .section-head h2 { font-size: 1.6rem; font-weight: 600; letter-spacing: -0.3px; }
    .section-head a { font-weight: 500; color: #555; font-size: 0.9rem; border-bottom: 1px solid #ccc; cursor: pointer; }
    .section-head a:hover { color: #b8915c; }

    .product-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 28px 24px; margin-bottom: 40px; }
    .product-card { background: #fff; border-radius: 28px; padding: 20px 16px 22px; transition: 0.25s; border: 1px solid #f0ede8; display: flex; flex-direction: column; }
    .product-card:hover { transform: translateY(-8px); box-shadow: 0 18px 40px rgba(0,0,0,0.04); border-color: #ddd; }
    .product-card .img-box { 
      background: #f4f1ec; 
      border-radius: 20px; 
      height: 180px; 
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
    .product-card .brand { font-size: 0.7rem; text-transform: uppercase; letter-spacing: 0.5px; color: #888; margin-top: 10px; }
    .product-card .category-tag { font-size: 0.65rem; color: #b8915c; background: #f7f5f2; padding: 2px 10px; border-radius: 60px; display: inline-block; margin-top: 2px; width: fit-content; }
    .product-card h4 { font-weight: 600; font-size: 1rem; margin-top: 2px; }
    .product-card .price { font-weight: 700; color: #1c1c1c; font-size: 1.1rem; margin: 6px 0 12px; }
    .product-card .price small { font-weight: 400; color: #999; font-size: 0.8rem; margin-left: 8px; text-decoration: line-through; }
    .product-card .actions { display: flex; gap: 10px; margin-top: auto; }
    .product-card .actions button { background: #f2efea; border: none; padding: 8px 0; border-radius: 60px; font-weight: 500; font-size: 0.8rem; cursor: pointer; transition: 0.2s; flex: 1; }
    .product-card .actions button:last-child { background: #1c1c1c; color: #fff; }
    .product-card .actions button:last-child:hover { background: #b8915c; }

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

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 70px; padding: 48px 0 24px; }
    .footer .container { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 36px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 14px; font-size: 1rem; }
    .footer a { display: block; margin: 6px 0; font-size: 0.85rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 34px; padding-top: 20px; text-align: center; font-size: 0.75rem; color: #666; }

    @media (max-width: 1024px) {
      .product-detail { grid-template-columns: 1fr; padding: 24px; }
      .product-detail .image { height: 350px; }
      .product-grid { grid-template-columns: repeat(3, 1fr); }
    }
    @media (max-width: 768px) {
      .product-grid { grid-template-columns: repeat(2, 1fr); }
      .search-box { flex: 1 1 100%; }
      .category-bar ul { gap: 14px; }
      .product-detail .info .actions { flex-direction: column; }
    }
    @media (max-width: 600px) {
      .product-grid { grid-template-columns: 1fr; }
      .product-detail .image { height: 250px; }
      .product-detail .info h1 { font-size: 1.6rem; }
      .product-detail .info .price { font-size: 1.6rem; }
    }
  </style>
</head>
<body>
    <%@ include file="header.jsp"%>
  <main class="container">
    <div class="breadcrumb">
      <a href="index">Home</a> / 
      <a href="products">Products</a> / 
      <span id="breadcrumbCategory">Men</span> / 
      <span id="breadcrumbName">Loading...</span>
    </div>

<div class="product-detail">

    <div class="image">
        <img src="<%= product.getImage() %>" alt="Product">
    </div>

    <div class="info">

        <div class="brand"><%= product.getBrand() %></div>

        <h1><%= product.getName() %></h1>

        <span class="category-tag"><%= product.getCategory() %></span>

        <div class="rating">
            <span class="stars">★★★★★</span>
            <span class="count">(124 Reviews)</span>
        </div>

        <div class="price">
            ₹ <%= product.getPrice() %>

            <% if(product.getOriginalPrice()!=null){ %>

                <small>₹ <%= product.getOriginalPrice() %></small>

            <% } %>

        </div>

        <div class="description">
            <%= product.getDescription() %>
        </div>

        <form action="addtocart" method="post">

            <input type="hidden"
                   name="productId"
                   value="<%= product.getId() %>">

            <div style="margin-top:20px;">
                <strong>Size :</strong>

                <div class="size-select">

                    <label>
                        <input type="radio" name="size" value="S" checked>
                        S
                    </label>

                    <label>
                        <input type="radio" name="size" value="M">
                        M
                    </label>

                    <label>
                        <input type="radio" name="size" value="L">
                        L
                    </label>

                    <label>
                        <input type="radio" name="size" value="XL">
                        XL
                    </label>

                </div>
            </div>

            <div class="quantity-select">

                <label>Quantity :</label>

                <input type="number"
                       name="quantity"
                       value="1"
                       min="1"
                       max="<%= product.getStock() %>"
                       style="width:70px;padding:8px;">

            </div>

            <div class="actions">

                <button type="submit" class="btn-primary">
                    <i class="fas fa-shopping-cart"></i>
                    Add To Cart
                </button>

                <button type="button"
                        class="btn-wishlist"
                        onclick="location.href='addtowishlist?id=<%= product.getId() %>'">

                    <i class="far fa-heart"></i>
                    Wishlist

                </button>

            </div>

        </form>

        <div class="delivery-info">

            <div>
                <i class="fas fa-truck"></i>
                Free delivery on orders above ₹750
            </div>

            <div>
                <i class="fas fa-undo"></i>
                30-day easy returns
            </div>

            <div>
                <i class="fas fa-shield-alt"></i>
                Secure payment
            </div>

        </div>

    </div>

</div>

    <div class="section-head">
      <h2>You May Also Like</h2>
      <a href="products">View all →</a>
    </div>
    <div class="product-grid" id="relatedProducts"></div>
  </main>

  <%@ include file="footer.jsp" %>

  <div class="toast" id="toast">
    <i class="fas fa-check-circle"></i>
    <span id="toastMessage">Added to cart!</span>
  </div>

  <script>
    
  </script>
</body>
</html>