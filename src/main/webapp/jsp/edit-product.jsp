<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>

<%@ page import="com.voguestreet.bean.Product"%>

<%
Product product = (Product)request.getAttribute("product");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin · Edit Product</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet" />
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Inter', sans-serif; background: #f7f5f2; color: #1c1c1c; line-height: 1.5; }
    a { text-decoration: none; color: inherit; }
    
    .admin-wrapper {
      display: flex;
      min-height: 100vh;
    }

    .sidebar {
      width: 260px;
      background: #1c1c1c;
      color: #b0b0b0;
      padding: 24px 0;
      position: fixed;
      height: 100vh;
      overflow-y: auto;
      z-index: 100;
      transition: 0.3s;
    }
    .sidebar .logo {
      font-size: 1.5rem;
      font-weight: 700;
      color: #fff;
      padding: 0 24px 30px 24px;
      border-bottom: 1px solid #333;
      margin-bottom: 20px;
    }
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
    .sidebar .nav-item:hover {
      background: #2a2a2a;
      color: #fff;
    }
    .sidebar .nav-item.active {
      background: #2a2a2a;
      color: #b8915c;
      border-left-color: #b8915c;
    }
    .sidebar .nav-item i { width: 20px; font-size: 1.1rem; }
    .sidebar .nav-item span { font-size: 0.9rem; font-weight: 500; }

    .main-content {
      margin-left: 260px;
      flex: 1;
      padding: 24px 32px;
    }

    .top-bar {
      background: #fff;
      padding: 16px 24px;
      border-radius: 16px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 28px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.04);
      border: 1px solid #f0ede8;
    }
    .top-bar h2 { font-size: 1.4rem; font-weight: 600; }
    .top-bar .admin-info {
      display: flex;
      align-items: center;
      gap: 16px;
    }
    .top-bar .admin-info span { font-size: 0.9rem; color: #777; }
    .top-bar .admin-info .avatar {
      width: 40px;
      height: 40px;
      border-radius: 50%;
      background: #b8915c;
      color: #fff;
      display: flex;
      align-items: center;
      justify-content: center;
      font-weight: 600;
    }

    .alert {
      padding: 16px 20px;
      border-radius: 12px;
      margin-bottom: 20px;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .alert-success {
      background: #d4edda;
      color: #155724;
      border: 1px solid #c3e6cb;
    }
    .alert-danger {
      background: #f8d7da;
      color: #721c24;
      border: 1px solid #f5c6cb;
    }
    .alert i { font-size: 1.2rem; }

    .form-container {
      background: #fff;
      border-radius: 20px;
      padding: 32px;
      border: 1px solid #f0ede8;
      max-width: 900px;
    }
    .form-container .form-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 24px;
      padding-bottom: 16px;
      border-bottom: 1px solid #f0ede8;
    }
    .form-container .form-header h3 {
      font-size: 1.2rem;
      font-weight: 600;
    }
    .form-container .form-header .back-link {
      color: #777;
      font-size: 0.9rem;
      transition: 0.2s;
    }
    .form-container .form-header .back-link:hover {
      color: #b8915c;
    }

    .form-row {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 20px;
    }
    .form-group {
      margin-bottom: 20px;
    }
    .form-group label {
      display: block;
      font-weight: 600;
      font-size: 0.85rem;
      margin-bottom: 6px;
      color: #333;
    }
    .form-group label .required {
      color: #e74c3c;
      margin-left: 2px;
    }
    .form-group input,
    .form-group select,
    .form-group textarea {
      width: 100%;
      padding: 12px 16px;
      border: 1px solid #e0ddd8;
      border-radius: 12px;
      font-size: 0.95rem;
      background: #faf8f6;
      outline: none;
      transition: 0.2s;
      font-family: inherit;
    }
    .form-group input:focus,
    .form-group select:focus,
    .form-group textarea:focus {
      border-color: #b8915c;
      background: #fff;
      box-shadow: 0 0 0 3px rgba(184, 145, 92, 0.1);
    }
    .form-group textarea {
      resize: vertical;
      min-height: 100px;
    }
    .form-group .help-text {
      font-size: 0.75rem;
      color: #999;
      margin-top: 4px;
    }
    .form-group .product-id-display {
      background: #f2efea;
      padding: 12px 16px;
      border-radius: 12px;
      font-weight: 600;
      color: #555;
      display: inline-block;
    }

    .image-upload-area {
      border: 2px dashed #e0ddd8;
      border-radius: 12px;
      padding: 30px;
      text-align: center;
      cursor: pointer;
      transition: 0.2s;
      background: #faf8f6;
    }
    .image-upload-area:hover {
      border-color: #b8915c;
      background: #f7f5f2;
    }
    .image-upload-area i {
      font-size: 2.5rem;
      color: #b8915c;
      display: block;
      margin-bottom: 8px;
    }
    .image-upload-area p {
      color: #777;
      font-size: 0.9rem;
    }
    .image-upload-area .sub-text {
      font-size: 0.75rem;
      color: #999;
    }
    .image-preview {
      display: flex;
      gap: 12px;
      flex-wrap: wrap;
      margin-top: 12px;
    }
    .image-preview .preview-item {
      width: 80px;
      height: 80px;
      border-radius: 12px;
      overflow: hidden;
      border: 1px solid #e0ddd8;
      position: relative;
    }
    .image-preview .preview-item img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
    .image-preview .preview-item .remove-img {
      position: absolute;
      top: -6px;
      right: -6px;
      background: #e74c3c;
      color: #fff;
      border-radius: 50%;
      width: 20px;
      height: 20px;
      font-size: 0.6rem;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      border: none;
    }

    .form-actions {
      display: flex;
      gap: 12px;
      margin-top: 24px;
      padding-top: 20px;
      border-top: 1px solid #f0ede8;
    }
    .btn-primary {
      background: #b8915c;
      color: #fff;
      padding: 12px 32px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.95rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-primary:hover {
      background: #a07d4a;
    }
    .btn-secondary {
      background: #f2efea;
      color: #1c1c1c;
      padding: 12px 32px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.95rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-secondary:hover {
      background: #e0ddd8;
    }
    .btn-danger {
      background: #e74c3c;
      color: #fff;
      padding: 12px 32px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.95rem;
      cursor: pointer;
      transition: 0.2s;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      font-family: inherit;
    }
    .btn-danger:hover {
      background: #c0392b;
    }

    .footer { background: #0f0f0f; color: #b0b0b0; margin-top: 50px; padding: 32px 0 20px; border-radius: 16px; }
    .footer .container { max-width: 1380px; margin: 0 auto; padding: 0 24px; display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 30px; }
    .footer h5 { color: #fff; font-weight: 600; margin-bottom: 12px; font-size: 0.95rem; }
    .footer a { display: block; margin: 4px 0; font-size: 0.8rem; transition: 0.2s; }
    .footer a:hover { color: #fff; }
    .footer-bottom { border-top: 1px solid #222; margin-top: 24px; padding-top: 16px; text-align: center; font-size: 0.7rem; color: #666; }

    @media (max-width: 768px) {
      .sidebar { width: 200px; }
      .main-content { margin-left: 200px; padding: 16px; }
      .form-row { grid-template-columns: 1fr; }
      .form-container { padding: 20px; }
      .top-bar { flex-direction: column; align-items: flex-start; gap: 12px; }
      .form-actions { flex-direction: column; }
      .form-actions .btn-primary,
      .form-actions .btn-secondary,
      .form-actions .btn-danger { width: 100%; justify-content: center; }
    }
    @media (max-width: 576px) {
      .sidebar { width: 60px; }
      .sidebar .logo { font-size: 0; padding: 0 12px 20px 12px; }
      .sidebar .logo span { font-size: 1.2rem; }
      .sidebar .nav-item span { display: none; }
      .sidebar .nav-item { padding: 14px 18px; justify-content: center; }
      .main-content { margin-left: 60px; padding: 12px; }
    }
  </style>
</head>
<body>
  <div class="admin-wrapper">
    <!-- ===== SIDEBAR ===== -->
    <%@ include file="sidebar.jsp" %>

    <!-- ===== MAIN CONTENT ===== -->
    <main class="main-content">
      <!-- ===== TOP BAR ===== -->
      <div class="top-bar">
        <h2><i class="fas fa-edit" style="color:#b8915c;"></i> Edit Product</h2>
        <div class="admin-info">
          <span><i class="far fa-calendar-alt"></i> July 2026</span>
          <span>|</span>
          <span>Admin</span>
          <div class="avatar">A</div>
        </div>
      </div>

      <!-- ===== SUCCESS ALERT ===== -->
      <div class="alert alert-success" style="display: none;" id="successAlert">
        <i class="fas fa-check-circle"></i>
        <span id="successMessage">Product updated successfully!</span>
      </div>

      <!-- ===== ERROR ALERT ===== -->
      <div class="alert alert-danger" style="display: none;" id="errorAlert">
        <i class="fas fa-exclamation-circle"></i>
        <span id="errorMessage">Failed to update product. Please try again.</span>
      </div>

      <!-- ===== FORM ===== -->
      <div class="form-container">
        <div class="form-header">
          <h3><i class="fas fa-box" style="color:#b8915c;"></i> Product Information</h3>
          <a href="admin-products.html" class="back-link"><i class="fas fa-arrow-left"></i> Back to Products</a>
        </div>

        <form action="update-product" method="post" enctype="multipart/form-data">
          <input type="hidden" name="id" value="<%= product.getId() %>">
          <div class="form-group">
            <label>Product ID</label>
            <div class="product-id-display">#<%= product.getId() %></div>
          </div>

          <div class="form-row">
            <div class="form-group">
              <label>Product Name <span class="required">*</span></label>
              <input type="text" id="productName" name="name" value="<%= product.getName() %>" required>
            </div>
            <div class="form-group">
              <label>SKU <span class="required">*</span></label>
              <input type="text" id="productSku" name="sku" value="<%= product.getSku() %>" required>
            </div>
          </div>

          <div class="form-row">
            <div class="form-group">
              <label>Category <span class="required">*</span></label>
              <select id="productCategory" name="category" required>
                <option value="Women"
				<%= product.getCategory().equals("Women") ? "selected" : "" %>>
				Women
				</option>
				
				<option value="Men"
				<%= product.getCategory().equals("Men") ? "selected" : "" %>>
				Men
				</option>
				
				<option value="Kids"
				<%= product.getCategory().equals("Kids") ? "selected" : "" %>>
				Kids
				</option>
				
				<option value="Accessories"
				<%= product.getCategory().equals("Accessories") ? "selected" : "" %>>
				Accessories
				</option>
				
				<option value="Luxury"
				<%= product.getCategory().equals("Luxury") ? "selected" : "" %>>
				Luxury
				</option>
				
				<option value="Footwear"
				<%= product.getCategory().equals("Footwear") ? "selected" : "" %>>
				Footwear
				</option>
              </select>
            </div>
            <div class="form-group">
              <label>Brand <span class="required">*</span></label>
              <select id="productBrand" name = "brand" required>
                <option value="">Select Brand</option>
                <option value="Essential" selected>Essential</option>
                <option value="Studio">Studio</option>
                <option value="Walk">Walk</option>
                <option value="Apex">Apex</option>
                <option value="Luxe">Luxe</option>
                <option value="Sight">Sight</option>
                <option value="Haven">Haven</option>
                <option value="Step">Step</option>
                <option value="Tailor">Tailor</option>
                <option value="Aurum">Aurum</option>
                <option value="Mini">Mini</option>
                <option value="Classic">Classic</option>
              </select>
            </div>
          </div>

          <div class="form-row">
            <div class="form-group">
              <label>Price (₹) <span class="required">*</span></label>
              <input type="number" id="productPrice" name="price" value="<%= product.getPrice() %>" required>
            </div>
            <div class="form-group">
              <label>Original Price (₹)</label>
             <input type="number" id="productOriginalPrice" name="originalPrice" value="<%= product.getOriginalPrice() %>">
              <div class="help-text">Leave blank if no discount</div>
            </div>
          </div>

          <div class="form-row">
            <div class="form-group">
              <label>Stock Quantity <span class="required">*</span></label>
              <input type="number" id="productStock" name="stock" value="<%= product.getStock() %>" required>
            </div>
            <div class="form-group">
              <label>Status <span class="required">*</span></label>
              <select id="productStatus" name="status" required>
                <option value="active"
					<%= product.getStatus().equalsIgnoreCase("active") ? "selected" : "" %>>
					Active
					</option>
					
					<option value="inactive"
					<%= product.getStatus().equalsIgnoreCase("inactive") ? "selected" : "" %>>
					Inactive
					</option>
					
					<option value="low-stock"
					<%= product.getStatus().equalsIgnoreCase("low-stock") ? "selected" : "" %>>
					Low Stock
					</option>
              </select>
            </div>
          </div>

          <div class="form-group">
            <label>Description <span class="required">*</span></label>
            <textarea id="productDescription" name="description" required><%= product.getDescription() %></textarea>
          </div>

          <div class="form-group">
            <label>Product Image</label>
            <div class="image-upload-area" onclick="document.getElementById('imageUpload').click()">
              <i class="fas fa-cloud-upload-alt"></i>
              <p>Click to upload new product image</p>
              <span class="sub-text">PNG, JPG, WEBP up to 5MB</span>
            </div>
            <input type="file" id="imageUpload" name="imageFile" accept="image/*">
            
            <!-- Current Image Preview -->
            <div class="image-preview" id="imagePreview">
              <div class="preview-item">
               <img src="<%= product.getImage() %>">
                <button class="remove-img" onclick="removeCurrentImage()">×</button>
              </div>
            </div>
          </div>

          <div class="form-actions">
            <button type="submit" class="btn-primary"><i class="fas fa-save"></i> Update Product</button>
            <button type="reset" class="btn-secondary"><i class="fas fa-undo"></i> Reset</button>
            <button type="button" class="btn-danger" onclick="if(confirm('Are you sure you want to cancel?')){
            window.location.href='admin-products';
        }">

    <i class="fas fa-times"></i>
    Cancel

</button>
          </div>
        </form>
      </div>

      <!-- ===== FOOTER ===== -->
      <footer class="footer">
        <div class="container">
          <div><h5>VogueStreet</h5><a href="about.html">About us</a><a href="contact.html">Contact</a></div>
          <div><h5>Customer care</h5><a href="my-orders.html">My orders</a><a href="wishlist.html">Wishlist</a><a href="faq.html">FAQ</a></div>
          <div><h5>Policies</h5><a href="privacy-policy.html">Privacy</a><a href="terms.html">Terms</a></div>
          <div><h5>Connect</h5><a href="#"><i class="fab fa-instagram"></i> Instagram</a><a href="#"><i class="fab fa-youtube"></i> YouTube</a></div>
        </div>
        <div class="footer-bottom">&copy; 2026 VogueStreet · Admin Panel</div>
      </footer>
    </main>
  </div>

  <script>
    
  </script>
</body>
</html>