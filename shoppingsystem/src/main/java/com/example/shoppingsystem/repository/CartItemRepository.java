package com.example.shoppingsystem.repository;

import com.example.shoppingsystem.model.Cart;
import com.example.shoppingsystem.model.CartItem;
import com.example.shoppingsystem.model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface CartItemRepository extends JpaRepository<CartItem, Long> {
    Optional<CartItem> findByCartAndProduct(Cart cart, Product product);
}