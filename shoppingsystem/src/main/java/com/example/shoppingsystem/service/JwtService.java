package com.example.shoppingsystem.service;

import com.example.shoppingsystem.model.User;

public interface JwtService {
    String generateToken(User user);
    String extractUsername(String token);
    boolean validateToken(String token, String email);
}