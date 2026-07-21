<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>

<%@page import="java.util.List"%>
<%@page import="com.voguestreet.bean.Product"%>

<%
List<Product> productList = (List<Product>)request.getAttribute("productList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · Products</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    
    .admin-wrapper { display: flex; min-height: 100vh; }
    .sidebar {
      width: 260px;
      background: #1c1c1c;
      color: #b0b0b0;
      padding: 24px 0;
      position: fixed;
      height: 100vh;
      overflow-y: auto;
      z-index: 100;
    }
    .sidebar .logo { font-size: 1.5rem; font-weight: 700; color: #fff; padding: 0 24px 30px 24px; border-bottom: 1px solid #333; margin-bottom: 20px; }
    .sidebar .logo span { color: #b8915c; }
    .sidebar .nav-item {
      display: flex;
      align-items: center;
      gap: 14px;
      padding: 12px 24px;
      color: #b0b0b0;
      transition: 0.2s;
      cursor: pointer;
      border-left: 3px solid transparent;
    }
    .sidebar .nav-item:hover { background: #2a2a2a; color: #fff; }
    .sidebar .nav-item.active { background: #2a2a2a; color: #b8915c; border-left-color: #b8915c; }
    .sidebar .nav-item i { width: 20px; font-size: 1.1rem; }
    .sidebar .nav-item span { font-size: 0.9rem; font-weight: 500; }

    .main-content { margin-left: 260px; flex: 1; padding: 24px 32px; }
    .top-bar {
      background: #fff;
      padding: 16px 24px;
      border-radius: 16px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 28px;
      border: 1px solid #f0ede8;
    }
    .top-bar h2 { font-size: 1.4rem; font-weight: 600; }
    .top-bar .admin-info { display: flex; align-items: center; gap: 16px; }
    .top-bar .admin-info span { font-size: 0.9rem; color: #777; }
    .top-bar .admin-info .avatar { width: 40px; height: 40px; border-radius: 50%; background: #b8915c; color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 600; }

    .table-container {
      background: #fff;
      border-radius: 20px;
      padding: 24px;
      border: 1px solid #f0ede8;
      overflow-x: auto;
    }
    .table-container .header-actions {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
      flex-wrap: wrap;
      gap: 12px;
    }
    .table-container .header-actions .search-filters {
      display: flex;
      gap: 12px;
      flex-wrap: wrap;
      flex: 1;
    }
    .table-container .header-actions input,
    .table-container .header-actions select {
      padding: 10px 18px;
      border-radius: 60px;
      border: 1px solid #e0ddd8;
      background: #faf8f6;
      font-size: 0.85rem;
      outline: none;
    }
    .table-container .header-actions input:focus,
    .table-container .header-actions select:focus { border-color: #b8915c; }
    .table-container .header-actions input { flex: 1; min-width: 200px; }
    .table-container .header-actions .btn-add {
      background: #b8915c;
      color: #fff;
      padding: 10px 24px;
      border-radius: 60px;
      font-weight: 600;
      border: none;
      cursor: pointer;
      transition: 0.2s;
    }
    .table-container .header-actions .btn-add:hover { background: #1c1c1c; }

    table { width: 100%; border-collapse: collapse; }
    table th { text-align: left; padding: 12px 8px; border-bottom: 2px solid #f0ede8; font-weight: 600; font-size: 0.85rem; color: #555; }
    table td { padding: 12px 8px; border-bottom: 1px solid #f0ede8; font-size: 0.9rem; }
    .status-badge {
      padding: 4px 14px;
      border-radius: 60px;
      font-size: 0.7rem;
      font-weight: 600;
      display: inline-block;
    }
    .status-badge.active { background: #d4edda; color: #155724; }
    .status-badge.inactive { background: #f8d7da; color: #721c24; }
    .status-badge.low-stock { background: #fff3cd; color: #856404; }
    .actions a { margin: 0 6px; color: #777; transition: 0.2s; }
    .actions a:hover { color: #b8915c; }
    
    .product-thumb {
      width: 50px;
      height: 50px;
      border-radius: 8px;
      overflow: hidden;
      display: inline-block;
      vertical-align: middle;
      margin-right: 10px;
      background: #f4f1ec;
    }
    .product-thumb img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
    .product-name {
      display: inline-block;
      vertical-align: middle;
    }

    .pagination-controls {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-top: 16px;
      font-size: 0.85rem;
      color: #777;
      flex-wrap: wrap;
      gap: 12px;
    }
    .pagination-controls .page-buttons {
      display: flex;
      gap: 8px;
    }
    .pagination-controls .page-buttons button {
      padding: 6px 14px;
      border-radius: 60px;
      border: 1px solid #e0ddd8;
      background: #fff;
      cursor: pointer;
      transition: 0.2s;
      font-family: inherit;
      font-size: 0.85rem;
    }
    .pagination-controls .page-buttons button:hover:not(:disabled) {
      background: #b8915c;
      color: #fff;
      border-color: #b8915c;
    }
    .pagination-controls .page-buttons button.active {
      background: #1c1c1c;
      color: #fff;
      border-color: #1c1c1c;
    }
    .pagination-controls .page-buttons button:disabled {
      opacity: 0.4;
      cursor: not-allowed;
    }
    .no-results {
      text-align: center;
      padding: 40px 20px;
      color: #999;
    }
    .no-results i { font-size: 2.5rem; display: block; margin-bottom: 8px; }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 40px; padding: 32px 0 20px; border-radius: 16px; }
    .footer .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 30px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 12px; font-size: 0.95rem; }
    .footer a { display: block; margin: 4px 0; font-size: 0.8rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 24px; padding-top: 16px; text-align: center; font-size: 0.7rem; color: #666; }

    @media (max-width: 768px) { .sidebar { width: 200px; } .main-content { margin-left: 200px; padding: 16px; } }
    @media (max-width: 576px) { 
      .sidebar { width: 60px; } 
      .sidebar .logo { font-size: 0; padding: 0 12px 20px 12px; } 
      .sidebar .logo span { font-size: 1.2rem; } 
      .sidebar .nav-item span { display: none; } 
      .sidebar .nav-item { padding: 14px 18px; justify-content: center; } 
      .main-content { margin-left: 60px; padding: 12px; } 
      .table-container .header-actions { flex-direction: column; align-items: stretch; }
      .table-container .header-actions .search-filters { flex-direction: column; }
      .pagination-controls { flex-direction: column; align-items: center; }
    }
  </style>
</head>
<body>
  <div class="admin-wrapper">
    	  <%@ include file="sidebar.jsp" %>

    <main class="main-content">
      <div class="top-bar">
        <h2><i class="fas fa-box" style="color:#b8915c;"></i> Product Management</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> June 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <div class="table-container">
        <div class="header-actions">
          <div class="search-filters">
            <input type="text" id="searchInput" placeholder="Search products by name or seller..." onkeyup="searchProducts()" />
            <select id="categoryFilter" onchange="searchProducts()">
              <option value="all">All Categories</option>
              <option value="Women">Women</option>
              <option value="Men">Men</option>
              <option value="Kids">Kids</option>
              <option value="Accessories">Accessories</option>
              <option value="Luxury">Luxury</option>
            </select>
            <select id="statusFilter" onchange="searchProducts()">
              <option value="all">All Status</option>
              <option value="active">Active</option>
              <option value="inactive">Inactive</option>
              <option value="low-stock">Low Stock</option>
            </select>
          </div>
         <a href="add-product" class="btn-add">
    <i class="fas fa-plus"></i> Add Product
</a>
        </div>
        <div style="overflow-x:auto;">
          <table>
            <thead>
              <tr>
                <th>Product</th>
                <th>Seller</th>
                <th>Category</th>
                <th>Price</th>
                <th>Stock</th>
                <th>Status</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>

			<%
			if(productList != null){
			
			    for(Product p : productList){
			%>
			
			<tr>
			
			    <td>
			
			        <span class="product-thumb">
			
			            <img src="<%=p.getImage()%>">
			
			        </span>
			
			        <span class="product-name">
			
			            <%=p.getName()%>
			
			        </span>
			
			    </td>
			
			    <td><%=p.getBrand()%></td>
			
			    <td>
			
			        <span style="background:#f2efea;
			                     padding:2px 12px;
			                     border-radius:60px;
			                     font-size:0.75rem;">
			
			            <%=p.getCategory()%>
			
			        </span>
			
			    </td>
			
			    <td>₹ <%=p.getPrice()%></td>
			
			    <td><%=p.getStock()%></td>
			
			    <td>
			
			        <span class="status-badge
			        <%= p.getStatus().equalsIgnoreCase("Active")
			                ? "active"
			                : p.getStatus().equalsIgnoreCase("Low Stock")
			                ? "low-stock"
			                : "inactive" %>">
			
			            <%=p.getStatus()%>
			
			        </span>
			
			    </td>
			
			    <td class="actions">
			
			        <a href="edit-product?id=<%=p.getId()%>">
			
			            <i class="fas fa-edit"></i>
			
			        </a>
			
			        <a href="delete-product?id=<%=p.getId()%>"
			           onclick="return confirm('Delete this product?')">
			
			            <i class="fas fa-trash"
			               style="color:red"></i>
			
			        </a>
			
			    </td>
			
			</tr>
			
			<%
			    }
			}
			%>
			
			</tbody>
          </table>
        </div>
        <div class="pagination-controls">
          <span id="showingInfo">Showing 1-5 of 342 products</span>
          <div class="page-buttons" id="paginationButtons">
            <!-- Pagination buttons will be rendered by JavaScript -->
          </div>
        </div>
      </div>

      <footer class="footer">
        <div class="container">
          <div><h5>VogueStreet</h5><a href="about">About us</a><a href="contact">Contact</a></div>
          <div><h5>Customer care</h5><a href="my-orders">My orders</a><a href="wishlist">Wishlist</a><a href="faq">FAQ</a></div>
          <div><h5>Policies</h5><a href="privacy-policy">Privacy</a><a href="terms">Terms</a></div>
          <div><h5>Connect</h5><a href="#"><i class="fab fa-instagram"></i> Instagram</a><a href="#"><i class="fab fa-youtube"></i> YouTube</a></div>
        </div>
        <div class="footer-bottom">&copy; 2026 VogueStreet · Admin Panel</div>
      </footer>
    </main>
  </div>

  <script>
    // Product Data with images - 20 products for demo
    
  </script>
</body>
</html>