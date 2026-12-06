package com.shopmilk.controller;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

import com.shopmilk.entities.CartItem;
import com.shopmilk.entities.User;
import com.shopmilk.service.CartItemService;

@RestController
@RequestMapping("/api/cart")
public class CartController {

    @Autowired
    private CartItemService cartItemService;

    private User getCurrentUser() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth != null && auth.isAuthenticated() && auth.getPrincipal() instanceof User) {
            return (User) auth.getPrincipal();
        }
        return null;
    }

    private Map<String, Object> buildCartResponse(User user) {
        Map<String, Object> res = new HashMap<>();
        if (user == null) {
            res.put("authenticated", false);
            res.put("items", new ArrayList<>());
            res.put("totalQty", 0);
            res.put("totalPrice", 0L);
            return res;
        }

        List<CartItem> cartItems = cartItemService.getCartByUserId(user.getId());
        List<Map<String, Object>> itemsJson = new ArrayList<>();
        int totalQty = 0;
        long totalPrice = 0L;

        for (CartItem ci : cartItems) {
            Map<String, Object> m = new HashMap<>();
            m.put("id", ci.getId());
            m.put("productId", ci.getProduct().getId());
            m.put("productName", ci.getProduct().getName());
            m.put("price", ci.getProduct().getPrice());
            m.put("image", ci.getProduct().getImage());
            m.put("quantity", ci.getQuantity());
            m.put("stock", ci.getProduct().getQuantity());
            itemsJson.add(m);

            totalQty += ci.getQuantity();
            totalPrice += ci.getProduct().getPrice() * ci.getQuantity();
        }

        res.put("authenticated", true);
        res.put("items", itemsJson);
        res.put("totalQty", totalQty);
        res.put("totalPrice", totalPrice);
        return res;
    }

    @GetMapping
    public ResponseEntity<Map<String, Object>> getCart() {
        return ResponseEntity.ok(buildCartResponse(getCurrentUser()));
    }

    @PostMapping("/add")
    public ResponseEntity<Map<String, Object>> addToCart(
            @RequestParam(value = "productId", required = false) Integer productId,
            @RequestParam(value = "productName", required = false) String productName,
            @RequestParam(value = "quantity", defaultValue = "1") int quantity) {
        User user = getCurrentUser();
        if (user == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Bạn cần đăng nhập để thêm vào giỏ hàng");
        }
        cartItemService.addToCart(user, productId, productName, quantity);
        return ResponseEntity.ok(buildCartResponse(user));
    }

    @PostMapping("/update")
    public ResponseEntity<Map<String, Object>> updateQuantity(
            @RequestParam("productId") Integer productId,
            @RequestParam("quantity") int quantity) {
        User user = getCurrentUser();
        if (user == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Chưa đăng nhập");
        }
        cartItemService.updateQuantity(user, productId, quantity);
        return ResponseEntity.ok(buildCartResponse(user));
    }

    @PostMapping("/remove")
    public ResponseEntity<Map<String, Object>> removeFromCart(
            @RequestParam(value = "productId", required = false) Integer productId,
            @RequestParam(value = "productName", required = false) String productName) {
        User user = getCurrentUser();
        if (user == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Chưa đăng nhập");
        }
        cartItemService.removeFromCart(user, productId, productName);
        return ResponseEntity.ok(buildCartResponse(user));
    }

    @PostMapping("/clear")
    public ResponseEntity<Map<String, Object>> clearCart() {
        User user = getCurrentUser();
        if (user == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Chưa đăng nhập");
        }
        cartItemService.clearCart(user.getId());
        return ResponseEntity.ok(buildCartResponse(user));
    }
}

