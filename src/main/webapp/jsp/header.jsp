<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.voguestreet.bean.Register" %>

<%
Register user = (Register) session.getAttribute("user");
%>

<div class="top-bar">
    <div class="container">
        <div>
            <i class="fas fa-truck"></i> Free shipping over ₹750
            <span style="margin-left:16px;">
                <i class="far fa-clock"></i> 30-day returns
            </span>
        </div>

        <div>

            <% if(user == null){ %>

                <a href="login">
                    <i class="far fa-user"></i> Sign in
                </a>

            <% } else { %>

                <a href="profile">
                    <i class="fas fa-user-circle"></i>
                    <%= user.getFullName() %>
                </a>

                &nbsp;&nbsp;

                <%
if(user != null){
%>

<a href="logout">Logout</a>

<%
}
%>

            <% } %>

            <a href="wishlist">Wishlist</a>
            <a href="contact">Help</a>

        </div>
    </div>
</div>

<header class="main-header">
    <div class="container">

        <div class="logo">
		    <a href="index" style="text-decoration: none; color: inherit;">
		        Vogue<span>Street</span>
		    </a>
		</div>

        <div class="search-box">
            <input type="text"
                   id="searchInput"
                   placeholder="Search for products..."
                   onkeyup="if(event.key==='Enter') window.location.href='products?search='+encodeURIComponent(this.value)" />

            <button onclick="window.location.href='products?search='+encodeURIComponent(document.getElementById('searchInput').value)">
                <i class="fas fa-search"></i> Search
            </button>
        </div>

        <div class="nav-icons">

            <a href="wishlist">
                <i class="far fa-heart"></i>
            </a>

            <a href="cart">
                <i class="fas fa-shopping-bag"></i>
                <span class="cart-badge" id="cartBadge">0</span>
            </a>

            <% if(user == null){ %>

                <a href="login">
                    <i class="far fa-user-circle"></i>
                </a>

            <% } else { %>

                <a href="profile" title="<%= user.getFullName() %>">
                    <i class="fas fa-user-circle"></i>
                </a>

            <% } %>

        </div>

    </div>
</header>

<nav class="category-bar">
    <div class="container">
        <ul>
            <li><a href="products?category=New Arrivals">New Arrivals</a></li>
            <li><a href="products?category=Women">Women</a></li>
            <li><a href="products?category=Men">Men</a></li>
            <li><a href="products?category=Kids">Kids</a></li>
            <li><a href="products?category=Accessories">Accessories</a></li>
            <li><a href="products?category=Luxury">Luxury</a></li>
            <li><a href="products?category=Sale">Sale</a></li>
        </ul>
    </div>
</nav>


