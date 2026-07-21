package com.voguestreet.interceptor;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Component
public class LoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        HttpSession session = request.getSession(false);

        String uri = request.getRequestURI();
        String context = request.getContextPath();

        // =========================
        // Public Pages
        // =========================

        if (uri.equals(context + "/")
                || uri.endsWith("/index")
                || uri.endsWith("/login")
                || uri.endsWith("/loginuser")
                || uri.endsWith("/register")
                || uri.endsWith("/registeruserdata")
                || uri.endsWith("/products")
                || uri.endsWith("/product-detail")
                || uri.endsWith("/about")
                || uri.endsWith("/contact")
                || uri.endsWith("/contactdata")
                || uri.endsWith("/faq")
                || uri.endsWith("/privacy-policy")
                || uri.endsWith("/terms")
                || uri.endsWith("/logout")
                || uri.contains("/css/")
                || uri.contains("/js/")
                || uri.contains("/images/")) {

            return true;
        }

        // =========================
        // Admin Pages
        // =========================

        if (uri.contains("admin")
                || uri.contains("add-product")
                || uri.contains("saveproduct")
                || uri.contains("edit-product")
                || uri.contains("update-product")
                || uri.contains("delete-product")
                || uri.contains("admin-users")
                || uri.contains("edit-user")
                || uri.contains("update-user")
                || uri.contains("delete-user")
                || uri.contains("admin-orders")
                || uri.contains("view-order")
                || uri.contains("update-order-status")
                || uri.contains("admin-categories")
                || uri.contains("add-category")
                || uri.contains("save-category")
                || uri.contains("edit-category")
                || uri.contains("update-category")
                || uri.contains("delete-category")
                || uri.contains("admin-contacts")
                || uri.contains("reply-contact")
                || uri.contains("send-reply")
                || uri.contains("resolve-contact")
                || uri.contains("delete-contact")) {

            if (session != null &&
                    session.getAttribute("admin") != null) {

                return true;
            }

            response.sendRedirect(context + "/login");
            return false;
        }

        // =========================
        // User Pages
        // =========================

        if (uri.contains("cart")
                || uri.contains("checkout")
                || uri.contains("wishlist")
                || uri.contains("profile")
                || uri.contains("my-orders")
                || uri.contains("placeorder")
                || uri.contains("addtocart")
                || uri.contains("addtowishlist")
                || uri.contains("removeCart")
                || uri.contains("increase")
                || uri.contains("decrease")) {

            if (session != null &&
                    session.getAttribute("user") != null) {

                return true;
            }

            response.sendRedirect(context + "/login");
            return false;
        }

        // Any other page
        return true;
    }
}