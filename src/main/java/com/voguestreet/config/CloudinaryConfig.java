package com.voguestreet.config;

import java.util.HashMap;
import java.util.Map;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.cloudinary.Cloudinary;

@Configuration
public class CloudinaryConfig {

    @Bean
    public Cloudinary cloudinary() {

        Map<String, String> config = new HashMap<>();

        config.put("cloud_name", "anuacfps");
        config.put("api_key", "272345446451567");
        config.put("api_secret", "dFtcCA2Jnhn6KxhiD-lpE4OmwJ8");

        return new Cloudinary(config);
    }
}