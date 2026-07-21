<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>

<%@ page import="java.util.List" %>
<%@ page import="com.voguestreet.bean.Product" %>

<%
    List<Product> products = (List<Product>)request.getAttribute("products");
    String categoryParam = request.getParameter("category");
    String searchParam = request.getParameter("search");
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>VogueStreet · Products</title>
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
    .category-bar ul li a.active { border-bottom-color: #b8915c; color: #000; }
    .page-header { margin: 30px 0 20px; }
    .page-header h1 { font-size: 2.2rem; font-weight: 700; }
    .page-header p { color: #777; margin-top: 4px; }
    
    /* Filter Section */
    .filter-section { 
      background: #fff; 
      border-radius: 28px; 
      padding: 24px 28px; 
      border: 1px solid #f0ede8; 
      margin-bottom: 30px;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 16px 24px;
    }
    .filter-section .filter-label { 
      font-weight: 600; 
      font-size: 0.85rem; 
      color: #555;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .filter-section select, 
    .filter-section input[type="text"] {
      padding: 10px 18px;
      border-radius: 60px;
      border: 1px solid #e0ddd8;
      background: #faf8f6;
      font-size: 0.85rem;
      outline: none;
      cursor: pointer;
      min-width: 140px;
      transition: 0.2s;
      font-family: inherit;
    }
    .filter-section select:focus,
    .filter-section input[type="text"]:focus {
      border-color: #b8915c;
      background: #fff;
    }
    .filter-section .price-range {
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .filter-section .price-range input {
      width: 100px;
      padding: 10px 12px;
      border-radius: 60px;
      border: 1px solid #e0ddd8;
      background: #faf8f6;
      font-size: 0.85rem;
      outline: none;
      transition: 0.2s;
      font-family: inherit;
    }
    .filter-section .price-range input:focus {
      border-color: #b8915c;
      background: #fff;
    }
    .filter-section .btn-filter {
      background: #1c1c1c;
      color: #fff;
      padding: 10px 28px;
      border: none;
      border-radius: 60px;
      font-weight: 600;
      font-size: 0.85rem;
      cursor: pointer;
      transition: 0.2s;
    }
    .filter-section .btn-filter:hover {
      background: #b8915c;
    }
    .filter-section .btn-reset {
      background: #f2efea;
      color: #1c1c1c;
      padding: 10px 24px;
      border: none;
      border-radius: 60px;
      font-weight: 500;
      font-size: 0.85rem;
      cursor: pointer;
      transition: 0.2s;
    }
    .filter-section .btn-reset:hover {
      background: #e0ddd8;
    }
    .filter-section .active-filters {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
      align-items: center;
    }
    .filter-section .active-filters .tag {
      background: #f0ede8;
      padding: 4px 14px;
      border-radius: 60px;
      font-size: 0.75rem;
      display: flex;
      align-items: center;
      gap: 6px;
    }
    .filter-section .active-filters .tag .remove {
      cursor: pointer;
      color: #999;
      font-weight: 700;
    }
    .filter-section .active-filters .tag .remove:hover {
      color: #c0392b;
    }
    .filter-section .results-count {
      font-size: 0.85rem;
      color: #777;
      margin-left: auto;
    }

    /* Product Grid - Fixed 4 columns */
    .product-grid { 
      display: grid; 
      grid-template-columns: repeat(4, 1fr); 
      gap: 28px 24px; 
      margin-bottom: 30px; 
    }
    .product-card { 
      background: #fff; 
      border-radius: 28px; 
      padding: 20px 16px 22px; 
      transition: 0.25s; 
      border: 1px solid #f0ede8; 
      display: flex; 
      flex-direction: column; 
    }
    .product-card:hover { 
      transform: translateY(-8px); 
      box-shadow: 0 18px 40px rgba(0,0,0,0.04); 
      border-color: #ddd; 
    }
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
    .product-card .brand { 
      font-size: 0.7rem; 
      text-transform: uppercase; 
      letter-spacing: 0.5px; 
      color: #888; 
      margin-top: 12px;
    }
    .product-card .category-tag {
      font-size: 0.65rem;
      color: #b8915c;
      background: #f7f5f2;
      padding: 2px 10px;
      border-radius: 60px;
      display: inline-block;
      margin-top: 2px;
      width: fit-content;
    }
    .product-card h4 { 
      font-weight: 600; 
      font-size: 1rem; 
      margin-top: 2px;
    }
    .product-card .price { 
      font-weight: 700; 
      color: #1c1c1c; 
      font-size: 1.2rem; 
      margin: 6px 0 12px; 
    }
    .product-card .price small { 
      font-weight: 400; 
      color: #999; 
      font-size: 0.8rem; 
      margin-left: 8px; 
      text-decoration: line-through; 
    }
    .product-card .actions { 
      display: flex; 
      gap: 10px; 
      margin-top: auto; 
    }
    .product-card .actions button { 
      background: #f2efea; 
      border: none; 
      padding: 10px 0; 
      border-radius: 60px; 
      font-weight: 500; 
      font-size: 0.8rem; 
      cursor: pointer; 
      transition: 0.2s; 
      flex: 1; 
    }
    .product-card .actions button:last-child { 
      background: #1c1c1c; 
      color: #fff; 
    }
    .product-card .actions button:last-child:hover { 
      background: #b8915c; 
    }
    .no-results {
      text-align: center;
      padding: 60px 20px;
      color: #999;
      grid-column: 1 / -1;
    }
    .no-results i {
      font-size: 3rem;
      margin-bottom: 12px;
      display: block;
    }

    /* Pagination */
    .pagination {
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 8px;
      margin: 10px 0 40px;
      flex-wrap: wrap;
    }
    .pagination button {
      padding: 10px 18px;
      border-radius: 60px;
      border: 1px solid #e0ddd8;
      background: #fff;
      font-weight: 500;
      font-size: 0.85rem;
      cursor: pointer;
      transition: 0.2s;
      font-family: inherit;
      min-width: 44px;
    }
    .pagination button:hover:not(:disabled) {
      background: #b8915c;
      color: #fff;
      border-color: #b8915c;
    }
    .pagination button.active {
      background: #1c1c1c;
      color: #fff;
      border-color: #1c1c1c;
    }
    .pagination button:disabled {
      opacity: 0.4;
      cursor: not-allowed;
    }
    .pagination .page-info {
      padding: 10px 16px;
      font-size: 0.85rem;
      color: #777;
    }

    /* Toast Notification */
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
    
    @media (max-width: 1200px) {
      .product-grid { grid-template-columns: repeat(3, 1fr); }
    }
    @media (max-width: 900px) {
      .product-grid { grid-template-columns: repeat(2, 1fr); }
    }
    @media (max-width: 600px) {
      .product-grid { grid-template-columns: 1fr; }
      .search-box { flex: 1 1 100%; } 
      .category-bar ul { gap: 14px; } 
      .filter-section { flex-direction: column; align-items: stretch; }
      .filter-section .price-range { flex-wrap: wrap; }
      .filter-section .results-count { margin-left: 0; }
      .pagination button { padding: 8px 14px; font-size: 0.8rem; min-width: 36px; }
    }
  </style>
</head>
<body>
  <%@ include file="header.jsp" %>
  <main class="container">
    <div class="page-header">
      <h1>All Products</h1>
      <p>Discover our complete collection of premium fashion.</p>
    </div>

    <!-- Filter Section -->
    <div class="filter-section" id="filterSection">
      <div class="filter-label"><i class="fas fa-sliders-h"></i> Filters</div>
      
      <select id="categoryFilter" onchange="applyFilters()">
        <option value="all">All Categories</option>
        <option value="New Arrivals">New Arrivals</option>
        <option value="Women">Women</option>
        <option value="Men">Men</option>
        <option value="Kids">Kids</option>
        <option value="Accessories">Accessories</option>
        <option value="Luxury">Luxury</option>
        <option value="Sale">Sale</option>
      </select>
      
      <select id="sortFilter" onchange="applyFilters()">
        <option value="default">Sort by: Default</option>
        <option value="price-low">Price: Low to High</option>
        <option value="price-high">Price: High to Low</option>
        <option value="name">Name: A to Z</option>
      </select>
      
      <div class="price-range">
        <span style="font-size:0.8rem; color:#777;">₹</span>
        <input type="number" id="minPrice" placeholder="Min" min="0" onchange="applyFilters()" />
        <span style="font-size:0.8rem; color:#777;">to</span>
        <input type="number" id="maxPrice" placeholder="Max" min="0" onchange="applyFilters()" />
      </div>
      
      <button class="btn-filter" onclick="applyFilters()"><i class="fas fa-filter"></i> Apply</button>
      <button class="btn-reset" onclick="resetFilters()"><i class="fas fa-undo"></i> Reset</button>
      
      <div class="results-count" id="resultsCount">Showing 0 products</div>
    </div>

    <!-- Active Filters Display -->
    <div class="filter-section" id="activeFiltersDisplay" style="padding: 12px 24px; margin-top: -10px; background: #faf8f6; border: 1px solid #f0ede8; display: none;">
      <div class="active-filters" id="activeFiltersTags"></div>
    </div>

    <div class="product-grid" id="productGrid">
      <!-- Products will be rendered here by JavaScript -->
    </div>

    <!-- Pagination -->
    <div class="pagination" id="pagination">
      <button id="prevPage" onclick="changePage(-1)"><i class="fas fa-chevron-left"></i></button>
      <div id="pageNumbers"></div>
      <button id="nextPage" onclick="changePage(1)"><i class="fas fa-chevron-right"></i></button>
    </div>
  </main>

  <%@ include file="footer.jsp" %>

  <!-- Toast Notification -->
  <div class="toast" id="toast">
    <i class="fas fa-check-circle"></i>
    <span id="toastMessage">Added to cart!</span>
  </div>

  <script>
    // Convert Java List to JavaScript array
    const products = [
      <% 
        if (products != null) {
          for (int i = 0; i < products.size(); i++) {
            Product p = products.get(i);
      %>
      {
        id: <%= p.getId() %>,
        name: "<%= p.getName() %>",
        brand: "<%= p.getBrand() %>",
        category: "<%= p.getCategory() %>",
        price: <%= p.getPrice() %>,
        originalPrice: <%= p.getOriginalPrice() %>,
        image: "<%= p.getImage() %>"
      }<%= i < products.size() - 1 ? "," : "" %>
      <% 
          }
        }
      %>
    ];

    // Get category and search parameters from URL
    const urlParams = new URLSearchParams(window.location.search);
    const categoryParam = urlParams.get('category');
    const searchParam = urlParams.get('search');

    let currentPage = 1;
    const itemsPerPage = 12;
    let filteredProducts = [...products];
    let cart = [];

    // Apply initial filters from URL parameters
    function applyInitialFilters() {
      if (categoryParam) {
        document.getElementById('categoryFilter').value = categoryParam;
        // Highlight active category in navigation
        document.querySelectorAll('.category-bar ul li a').forEach(link => {
          link.classList.remove('active');
          const linkCategory = link.getAttribute('href').split('category=')[1];
          if (linkCategory === categoryParam) {
            link.classList.add('active');
          }
        });
      }
      
      if (searchParam) {
        document.getElementById('searchInput').value = searchParam;
      }
      
      applyFilters();
    }

    // Load cart from localStorage
    function loadCart() {
      const savedCart = localStorage.getItem('cart');
      if (savedCart) {
        cart = JSON.parse(savedCart);
      }
      updateBadge();
    }

    function updateBadge() {
      const badge = document.getElementById('cartBadge');
      if (badge) {
        const totalItems = cart.reduce((sum, item) => sum + item.quantity, 0);
        badge.textContent = totalItems;
      }
    }

    function saveCart() {
      localStorage.setItem('cart', JSON.stringify(cart));
      updateBadge();
    }

    function showToast(message) {
      const toast = document.getElementById('toast');
      const toastMessage = document.getElementById('toastMessage');
      toastMessage.textContent = message;
      toast.classList.add('show');
      setTimeout(() => {
        toast.classList.remove('show');
      }, 2500);
    }

    function addToCart(id) {
      const product = products.find(p => p.id === id);
      if (!product) return;

      const existingItem = cart.find(item => item.id === product.id && item.size === 'M');
      
      if (existingItem) {
        existingItem.quantity += 1;
      } else {
        cart.push({
          id: product.id,
          name: product.name,
          price: product.price,
          originalPrice: product.originalPrice,
          image: product.image,
          size: 'M',
          quantity: 1,
          brand: product.brand
        });
      }

      saveCart();
      showToast(`🛍️ "${product.name}" added to cart!`);
    }

    function viewProduct(id) {
      const product = products.find(p => p.id === id);
      if (!product) return;
      sessionStorage.setItem('viewProduct', JSON.stringify(product));
      window.location.href = `product-details?id=${id}`;
    }

    function renderProducts(productsToRender) {
      const grid = document.getElementById('productGrid');
      const count = document.getElementById('resultsCount');
      
      if (!grid) return;
      
      if (productsToRender.length === 0) {
        grid.innerHTML = `
          <div class="no-results">
            <i class="fas fa-search"></i>
            <h3>No products found</h3>
            <p>Try adjusting your filters or search terms.</p>
          </div>
        `;
        count.textContent = 'Showing 0 products';
        document.getElementById('pagination').style.display = 'none';
        return;
      }

      const totalPages = Math.ceil(productsToRender.length / itemsPerPage);
      if (currentPage > totalPages) currentPage = totalPages;
      if (currentPage < 1) currentPage = 1;
      
      const startIndex = (currentPage - 1) * itemsPerPage;
      const endIndex = Math.min(startIndex + itemsPerPage, productsToRender.length);
      const pageItems = productsToRender.slice(startIndex, endIndex);

      grid.innerHTML = pageItems.map(p => `
        <div class="product-card" data-id="${p.id}">
          <div class="img-box">
            <img src="${p.image || 'https://via.placeholder.com/300x200'}" alt="${p.name}" loading="lazy" />
          </div>
          <div class="brand">${p.brand || 'Brand'}</div>
          <span class="category-tag">${p.category || 'Category'}</span>
          <h4>${p.name || 'Product'}</h4>
          <div class="price">₹ ${(p.price || 0).toLocaleString()} ${p.originalPrice ? `<small>₹ ${p.originalPrice.toLocaleString()}</small>` : ''}</div>
          <div class="actions">
            <button onclick="viewProduct(${p.id})"><i class="fas fa-shopping-bag"></i> Add</button>
            <button onclick="viewProduct(${p.id})"><i class="fas fa-eye"></i> View</button>
          </div>
        </div>
      `).join('');

      count.textContent = `Showing ${startIndex + 1}-${endIndex} of ${productsToRender.length} products`;
      updatePagination(totalPages);
      document.getElementById('pagination').style.display = 'flex';
    }

    function updatePagination(totalPages) {
      const pageNumbers = document.getElementById('pageNumbers');
      const prevBtn = document.getElementById('prevPage');
      const nextBtn = document.getElementById('nextPage');

      if (!pageNumbers || !prevBtn || !nextBtn) return;

      prevBtn.disabled = currentPage === 1;
      nextBtn.disabled = currentPage === totalPages || totalPages === 0;

      let html = '';
      const maxVisible = 5;
      let startPage = Math.max(1, currentPage - Math.floor(maxVisible / 2));
      let endPage = Math.min(totalPages, startPage + maxVisible - 1);
      
      if (endPage - startPage < maxVisible - 1) {
        startPage = Math.max(1, endPage - maxVisible + 1);
      }

      if (startPage > 1) {
        html += `<button onclick="goToPage(1)">1</button>`;
        if (startPage > 2) html += `<span style="padding: 0 4px; color:#999;">…</span>`;
      }

      for (let i = startPage; i <= endPage; i++) {
        html += `<button onclick="goToPage(${i})" class="${i === currentPage ? 'active' : ''}">${i}</button>`;
      }

      if (endPage < totalPages) {
        if (endPage < totalPages - 1) html += `<span style="padding: 0 4px; color:#999;">…</span>`;
        html += `<button onclick="goToPage(${totalPages})">${totalPages}</button>`;
      }

      pageNumbers.innerHTML = html;
    }

    function goToPage(page) {
      const totalPages = Math.ceil(filteredProducts.length / itemsPerPage);
      if (page < 1 || page > totalPages) return;
      currentPage = page;
      renderProducts(filteredProducts);
      document.getElementById('productGrid').scrollIntoView({ behavior: 'smooth', block: 'start' });
    }

    function changePage(delta) {
      const totalPages = Math.ceil(filteredProducts.length / itemsPerPage);
      const newPage = currentPage + delta;
      if (newPage < 1 || newPage > totalPages) return;
      goToPage(newPage);
    }

    function applyFilters() {
      const category = document.getElementById('categoryFilter').value;
      const sort = document.getElementById('sortFilter').value;
      const search = document.getElementById('searchInput').value.toLowerCase().trim();
      const minPrice = parseFloat(document.getElementById('minPrice').value) || 0;
      const maxPrice = parseFloat(document.getElementById('maxPrice').value) || Infinity;

      filteredProducts = products.filter(p => {
        if (category !== 'all' && p.category !== category) return false;
        if (search && !p.name.toLowerCase().includes(search) && !p.brand.toLowerCase().includes(search)) return false;
        if (p.price < minPrice || p.price > maxPrice) return false;
        return true;
      });

      if (sort === 'price-low') {
        filteredProducts.sort((a, b) => a.price - b.price);
      } else if (sort === 'price-high') {
        filteredProducts.sort((a, b) => b.price - a.price);
      } else if (sort === 'name') {
        filteredProducts.sort((a, b) => a.name.localeCompare(b.name));
      } else {
        filteredProducts.sort((a, b) => a.id - b.id);
      }

      currentPage = 1;
      renderProducts(filteredProducts);
      updateActiveFilters();
      
      // Update URL with category parameter if category is selected
      const currentCategory = document.getElementById('categoryFilter').value;
      const url = new URL(window.location);
      if (currentCategory !== 'all') {
        url.searchParams.set('category', currentCategory);
      } else {
        url.searchParams.delete('category');
      }
      
      // Keep search parameter if present
      const searchValue = document.getElementById('searchInput').value.trim();
      if (searchValue) {
        url.searchParams.set('search', searchValue);
      } else {
        url.searchParams.delete('search');
      }
      
      window.history.pushState({}, '', url);
    }

    function resetFilters() {
      document.getElementById('categoryFilter').value = 'all';
      document.getElementById('sortFilter').value = 'default';
      document.getElementById('searchInput').value = '';
      document.getElementById('minPrice').value = '';
      document.getElementById('maxPrice').value = '';
      applyFilters();
      
      // Remove category highlighting from navigation
      document.querySelectorAll('.category-bar ul li a').forEach(link => {
        link.classList.remove('active');
      });
    }

    function updateActiveFilters() {
      const container = document.getElementById('activeFiltersDisplay');
      const tags = document.getElementById('activeFiltersTags');
      const filters = [];

      const category = document.getElementById('categoryFilter').value;
      const search = document.getElementById('searchInput').value.trim();
      const minPrice = document.getElementById('minPrice').value;
      const maxPrice = document.getElementById('maxPrice').value;

      if (category !== 'all') filters.push({ 
        label: `Category: ${category}`, 
        remove: function() { document.getElementById('categoryFilter').value = 'all'; applyFilters(); } 
      });
      
      if (search) filters.push({ 
        label: `"${search}"`, 
        remove: function() { document.getElementById('searchInput').value = ''; applyFilters(); } 
      });
      
      if (minPrice || maxPrice) {
        let label = 'Price: ';
        if (minPrice && maxPrice) label += `₹${minPrice} - ₹${maxPrice}`;
        else if (minPrice) label += `₹${minPrice}+`;
        else if (maxPrice) label += `Up to ₹${maxPrice}`;
        filters.push({ 
          label: label, 
          remove: function() { document.getElementById('minPrice').value = ''; document.getElementById('maxPrice').value = ''; applyFilters(); } 
        });
      }

      if (filters.length === 0) {
        container.style.display = 'none';
        return;
      }

      container.style.display = 'flex';
      tags.innerHTML = filters.map(function(f) {
        return `
          <span class="tag">
            ${f.label}
            <span class="remove" onclick="(${f.remove.toString()})()">&times;</span>
          </span>
        `;
      }).join('');
    }

    // Add search functionality to the search box
    document.addEventListener('DOMContentLoaded', function() {
      // Apply initial filters from URL parameters
      applyInitialFilters();
      
      const searchInput = document.getElementById('searchInput');
      const searchButton = document.querySelector('.search-box button');
      
      function performSearch() {
        applyFilters();
      }

      if (searchButton) {
        searchButton.addEventListener('click', performSearch);
      }
      
      if (searchInput) {
        searchInput.addEventListener('keypress', function(e) {
          if (e.key === 'Enter') {
            performSearch();
          }
        });
      }
    });

    // Initialize
    loadCart();
  </script>
</body>
</html>