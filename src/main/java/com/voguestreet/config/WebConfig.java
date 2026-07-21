package com.voguestreet.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import com.voguestreet.interceptor.LoginInterceptor;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Autowired
    private LoginInterceptor loginInterceptor;

    @Override
    public void addInterceptors(InterceptorRegistry registry) {

        registry.addInterceptor(loginInterceptor)

        .addPathPatterns(

                // User Pages
                "/cart",
                "/checkout",
                "/placeorder",
                "/my-orders",
                "/wishlist",
                "/profile",
                "/updateprofile",
                "/addtocart",
                "/addtowishlist",
                "/removewishlist",
                "/increase",
                "/decrease",
                "/removeCart",

                // Admin Pages
                "/admin-dashboard",
                "/admin-analytics",
                "/admin-products",
                "/add-product",
                "/saveproduct",
                "/edit-product",
                "/update-product",
                "/delete-product",

                "/admin-users",
                "/edit-user",
                "/update-user",
                "/delete-user",

                "/admin-orders",
                "/view-order",
                "/update-order-status",

                "/admin-categories",
                "/add-category",
                "/save-category",
                "/edit-category",
                "/update-category",
                "/delete-category",

                "/admin-contacts",
                "/reply-contact",
                "/send-reply",
                "/resolve-contact",
                "/delete-contact"

        );
    }
}