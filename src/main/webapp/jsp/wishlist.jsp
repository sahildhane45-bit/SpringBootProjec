<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         isELIgnored="true"%>
         
 <%@page import="java.util.List"%>
<%@page import="com.voguestreet.bean.Wishlist"%>
<%@page import="com.voguestreet.bean.Product"%>

<%
List<Wishlist> wishlistList =
(List<Wishlist>)request.getAttribute("wishlistList");

List<Product> productList =
(List<Product>)request.getAttribute("productList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Wishlist</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    /* ===== RESET & BASE ===== */
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { 
      font-family: 'Inter', sans-serif; 
      background: #f8f6f3; 
      color: #1a1a1a; 
      line-height: 1.6; 
    }
    a { text-decoration: none; color: inherit; }
    img { max-width: 100%; display: block; }

    /* ===== UTILITY ===== */
    .container { max-width: 1280px; margin: 0 auto; padding: 0 24px; }
    .text-muted { color: #888; font-size: 0.875rem; }

    /* ===== TOP BAR ===== */
    .top-bar {
      background: #0f0f0f;
      color: #b0b0b0;
      font-size: 0.75rem;
      padding: 6px 0;
      border-bottom: 1px solid #1a1a1a;
    }
    .top-bar .container {
      display: flex;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 6px 20px;
    }
    .top-bar a {
      color: #b0b0b0;
      transition: color 0.2s;
      margin: 0 4px;
    }
    .top-bar a:hover { color: #fff; }

    /* ===== HEADER ===== */
    .main-header {
      background: #ffffff;
      padding: 16px 0;
      border-bottom: 1px solid #eee;
      position: sticky;
      top: 0;
      z-index: 100;
      box-shadow: 0 2px 12px rgba(0,0,0,0.03);
    }
    .main-header .container {
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      gap: 16px;
    }
    .logo {
      font-size: 1.8rem;
      font-weight: 700;
      letter-spacing: -0.5px;
    }
    .logo span { color: #b8915c; }

    .search-box {
      display: flex;
      flex: 1 1 300px;
      max-width: 480px;
      background: #f2efea;
      border-radius: 60px;
      padding: 4px 4px 4px 20px;
      align-items: center;
      transition: background 0.2s;
    }
    .search-box:focus-within { background: #e8e4de; }
    .search-box input {
      border: none;
      background: transparent;
      padding: 10px 0;
      width: 100%;
      outline: none;
      font-size: 0.9rem;
    }
    .search-box button {
      background: #1a1a1a;
      border: none;
      color: #fff;
      padding: 10px 24px;
      border-radius: 60px;
      cursor: pointer;
      font-weight: 600;
      font-size: 0.85rem;
      transition: background 0.2s;
      white-space: nowrap;
    }
    .search-box button:hover { background: #b8915c; }

    .nav-icons {
      display: flex;
      align-items: center;
      gap: 20px;
      font-size: 1.2rem;
    }
    .nav-icons a {
      position: relative;
      color: #1a1a1a;
      transition: color 0.2s;
    }
    .nav-icons a:hover { color: #b8915c; }
    .nav-icons .cart-badge {
      position: absolute;
      top: -10px;
      right: -12px;
      background: #b8915c;
      color: #fff;
      font-size: 0.6rem;
      font-weight: 700;
      padding: 2px 7px;
      border-radius: 30px;
      min-width: 20px;
      text-align: center;
    }
    .nav-icons .wishlist-active { color: #b8915c; }

    /* ===== CATEGORY NAV ===== */
    .category-bar {
      background: #fff;
      border-bottom: 1px solid #f0ede8;
      padding: 8px 0;
    }
    .category-bar ul {
      display: flex;
      flex-wrap: wrap;
      gap: 28px;
      font-weight: 500;
      font-size: 0.85rem;
    }
    .category-bar ul li a {
      color: #333;
      padding: 6px 0;
      border-bottom: 2px solid transparent;
      transition: border-color 0.2s, color 0.2s;
    }
    .category-bar ul li a:hover {
      border-bottom-color: #b8915c;
      color: #000;
    }

    /* ===== PAGE HEADER ===== */
    .page-header {
      margin: 32px 0 24px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 12px;
    }
    .page-header h1 {
      font-size: 2rem;
      font-weight: 700;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .page-header h1 i { color: #b8915c; }
    .page-header p { color: #777; margin-top: 4px; }
    .page-header .wishlist-count {
      font-size: 0.9rem;
      color: #888;
      background: #f2efea;
      padding: 4px 16px;
      border-radius: 60px;
    }

    /* ===== WISHLIST VERTICAL LIST ===== */
    .wishlist-container {
      background: #fff;
      border-radius: 24px;
      border: 1px solid #f0ede8;
      overflow: hidden;
      margin-bottom: 50px;
    }

    .wishlist-item {
      display: flex;
      align-items: center;
      padding: 20px 24px;
      border-bottom: 1px solid #f0ede8;
      transition: background 0.2s;
      gap: 24px;
    }
    .wishlist-item:last-child { border-bottom: none; }
    .wishlist-item:hover { background: #faf8f6; }

    .wishlist-item .item-image {
      width: 120px;
      height: 120px;
      flex-shrink: 0;
      background: #f6f4f0;
      border-radius: 16px;
      overflow: hidden;
    }
    .wishlist-item .item-image img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .wishlist-item .item-details {
      flex: 1;
      min-width: 0;
    }
    .wishlist-item .item-details .brand {
      font-size: 0.7rem;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      color: #999;
    }
    .wishlist-item .item-details h4 {
      font-size: 1.1rem;
      font-weight: 600;
      margin: 2px 0 4px;
    }
    .wishlist-item .item-details .category-tag {
      font-size: 0.65rem;
      color: #b8915c;
      background: #f7f5f2;
      padding: 2px 12px;
      border-radius: 60px;
      display: inline-block;
    }
    .wishlist-item .item-details .price {
      font-weight: 700;
      font-size: 1.2rem;
      margin-top: 6px;
    }
    .wishlist-item .item-details .price small {
      font-weight: 400;
      color: #aaa;
      font-size: 0.9rem;
      margin-left: 8px;
      text-decoration: line-through;
    }

    .wishlist-item .item-actions {
      display: flex;
      gap: 10px;
      flex-shrink: 0;
      align-items: center;
    }
    .wishlist-item .item-actions button {
      border: none;
      padding: 10px 20px;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.85rem;
      cursor: pointer;
      transition: all 0.25s ease;
      font-family: inherit;
      display: flex;
      align-items: center;
      gap: 8px;
      white-space: nowrap;
    }
    .wishlist-item .item-actions .btn-add-cart {
      background: #1a1a1a;
      color: #fff;
    }
    .wishlist-item .item-actions .btn-add-cart:hover {
      background: #b8915c;
    }
    .wishlist-item .item-actions .btn-remove {
      background: transparent;
      color: #999;
      padding: 10px 14px;
    }
    .wishlist-item .item-actions .btn-remove:hover {
      background: #fee;
      color: #e74c3c;
    }

    /* ===== EMPTY STATE ===== */
    .empty-wishlist {
      text-align: center;
      padding: 80px 20px 60px;
      color: #999;
    }
    .empty-wishlist .icon {
      font-size: 4.5rem;
      display: block;
      margin-bottom: 20px;
      color: #e0ddd8;
    }
    .empty-wishlist h3 {
      font-size: 1.6rem;
      color: #444;
      margin-bottom: 8px;
      font-weight: 600;
    }
    .empty-wishlist p {
      color: #999;
      max-width: 420px;
      margin: 0 auto 24px;
    }
    .empty-wishlist .btn-shop {
      display: inline-block;
      background: #1a1a1a;
      color: #fff;
      padding: 14px 44px;
      border-radius: 60px;
      font-weight: 600;
      transition: background 0.25s;
      font-size: 0.95rem;
    }
    .empty-wishlist .btn-shop:hover { background: #b8915c; }

    /* ===== TOAST NOTIFICATION ===== */
    .toast {
      position: fixed;
      bottom: 30px;
      right: 30px;
      background: #1a1a1a;
      color: #fff;
      padding: 16px 28px;
      border-radius: 16px;
      box-shadow: 0 8px 32px rgba(0,0,0,0.2);
      z-index: 999;
      transform: translateY(100px);
      opacity: 0;
      transition: all 0.4s cubic-bezier(0.22, 1, 0.36, 1);
      display: flex;
      align-items: center;
      gap: 12px;
      font-size: 0.95rem;
      max-width: 420px;
    }
    .toast.show {
      transform: translateY(0);
      opacity: 1;
    }
    .toast i { color: #2ecc71; font-size: 1.2rem; }
    .toast .toast-remove { color: #e74c3c; }

    /* ===== FOOTER ===== */
    .footer {
      background: #0f0f0f;
      color: #b0b0b0;
      margin-top: 40px;
      padding: 48px 0 24px;
    }
    .footer .container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
      gap: 36px;
    }
    .footer h5 {
      color: #fff;
      font-weight: 600;
      margin-bottom: 14px;
      font-size: 1rem;
    }
    .footer a {
      display: block;
      margin: 6px 0;
      font-size: 0.85rem;
      transition: color 0.2s;
    }
    .footer a:hover { color: #fff; }
    .footer-bottom {
      border-top: 1px solid #222;
      margin-top: 34px;
      padding-top: 20px;
      text-align: center;
      font-size: 0.75rem;
      color: #666;
    }

    /* ===== RESPONSIVE ===== */
    @media (max-width: 992px) {
      .wishlist-item {
        flex-wrap: wrap;
        padding: 16px 20px;
      }
      .wishlist-item .item-image {
        width: 100px;
        height: 100px;
      }
      .wishlist-item .item-actions {
        width: 100%;
        justify-content: flex-start;
        margin-top: 8px;
      }
    }
    @media (max-width: 768px) {
      .search-box { flex: 1 1 100%; }
      .category-bar ul { gap: 14px; }
      .page-header { flex-direction: column; align-items: flex-start; }
      .page-header h1 { font-size: 1.6rem; }
      .wishlist-item {
        flex-direction: column;
        align-items: flex-start;
        padding: 16px;
        gap: 14px;
      }
      .wishlist-item .item-image {
        width: 100%;
        height: 200px;
      }
      .wishlist-item .item-actions {
        flex-wrap: wrap;
        width: 100%;
      }
      .wishlist-item .item-actions button {
        flex: 1;
        justify-content: center;
        min-width: 120px;
      }
      .toast { left: 16px; right: 16px; bottom: 16px; max-width: none; }
    }
    @media (max-width: 480px) {
      .wishlist-item .item-actions button {
        font-size: 0.8rem;
        padding: 8px 14px;
      }
      .wishlist-item .item-details h4 { font-size: 1rem; }
    }
  </style>
</head>
<body>
  <!-- ===== TOP BAR ===== -->
  <%@ include file="header.jsp" %>
  <!-- ===== MAIN CONTENT ===== -->
  <main class="container">
    <div class="page-header">
      <div>
        <h1><i class="fas fa-heart"></i> My Wishlist</h1>
        <p>Save your favorite styles and shop them later.</p>
      </div>
      <span class="wishlist-count" id="wishlistCount">0 items</span>
    </div>

    <div class="wishlist-container" id="wishlistContainer">
      <div id="wishlistItems">
      	
				      	<%
				if(wishlistList.size()==0){
				%>
				
				<div class="empty-wishlist">
				    <span class="icon">
				        <i class="far fa-heart"></i>
				    </span>
				
				    <h3>Your Wishlist is Empty</h3>
				
				    <p>Add products to your wishlist.</p>
				
				    <a href="products" class="btn-shop">
				        Continue Shopping
				    </a>
				</div>
				
				<%
				}else{
				
				for(int i=0;i<wishlistList.size();i++){
				
				Wishlist w = wishlistList.get(i);
				Product p = productList.get(i);
				%>
				
				<div class="wishlist-item">
				
				    <div class="item-image">
				        <img src="<%= p.getImage() %>">
				    </div>
				
				    <div class="item-details">
				
				        <div class="brand">
				            <%= p.getBrand() %>
				        </div>
				
				        <h4>
				            <%= p.getName() %>
				        </h4>
				
				        <span class="category-tag">
				            <%= p.getCategory() %>
				        </span>
				
				        <div class="price">
				
				            ₹ <%= p.getPrice() %>
				
				            <%
				            if(p.getOriginalPrice()!=null){
				            %>
				
				            <small>
				                ₹ <%= p.getOriginalPrice() %>
				            </small>
				
				            <%
				            }
				            %>
				
				        </div>
				
				    </div>
				
				    <div class="item-actions">
				
				        <%-- <button class="btn-add-cart"
				        onclick="location.href='addtocart?id=<%= p.getId() %>'">
				
				            <i class="fas fa-shopping-cart"></i>
				
				            Add to Cart
				
				        </button> --%>
				        
				         <button class="btn-add-cart"
						        onclick="location.href='product-details?id=<%= p.getId() %>'">
						
						    <i class="fas fa-shopping-cart"></i>
						    Select Size & Add to Cart
						
						</button> 
						
						
				
				        <button class="btn-remove"
				        onclick="location.href='removewishlist?id=<%= w.getId() %>'">
				
				            <i class="fas fa-trash"></i>
				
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

  <!-- ===== FOOTER ===== -->
  <%@ include file="footer.jsp" %>

  <!-- ===== TOAST ===== -->
  <div class="toast" id="toast">
    <i class="fas fa-check-circle"></i>
    <span id="toastMessage">Added to cart!</span>
  </div>

  <script>
    
  </script>
</body>
</html>