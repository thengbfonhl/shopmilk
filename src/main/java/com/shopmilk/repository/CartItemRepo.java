package com.shopmilk.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.shopmilk.entities.CartItem;

@Repository
public interface CartItemRepo extends JpaRepository<CartItem, Integer> {
    List<CartItem> findByUserIdOrderByIdAsc(Integer userId);

    Optional<CartItem> findByUserIdAndProductId(Integer userId, Integer productId);

    void deleteByUserId(Integer userId);

    void deleteByUserIdAndProductId(Integer userId, Integer productId);
}

