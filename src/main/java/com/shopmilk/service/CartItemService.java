package com.shopmilk.service;

import java.util.List;

import com.shopmilk.entities.CartItem;
import com.shopmilk.entities.User;

public interface CartItemService {
    List<CartItem> getCartByUserId(Integer userId);

    CartItem addToCart(User user, Integer productId, String productName, int quantity);

    CartItem updateQuantity(User user, Integer productId, int quantity);

    void removeFromCart(User user, Integer productId, String productName);

    void clearCart(Integer userId);
}

