package com.shopmilk.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import com.shopmilk.entities.CartItem;
import com.shopmilk.entities.Product;
import com.shopmilk.entities.User;
import com.shopmilk.repository.CartItemRepo;
import com.shopmilk.repository.ProductRepo;

@Service
public class CartItemServiceImpl implements CartItemService {

    @Autowired
    private CartItemRepo cartItemRepo;

    @Autowired
    private ProductRepo productRepo;

    private Product resolveProduct(Integer productId, String productName) {
        Product product = null;
        if (productId != null) {
            product = productRepo.findById(productId).orElse(null);
        }
        if (product == null && productName != null && !productName.trim().isEmpty()) {
            product = productRepo.findFirstByNameOrderByIdAsc(productName.trim());
        }
        if (product == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Sản phẩm không tồn tại");
        }
        return product;
    }

    @Override
    public List<CartItem> getCartByUserId(Integer userId) {
        return cartItemRepo.findByUserIdOrderByIdAsc(userId);
    }

    @Override
    @Transactional
    public CartItem addToCart(User user, Integer productId, String productName, int quantity) {
        if (quantity <= 0) {
            quantity = 1;
        }
        Product product = resolveProduct(productId, productName);
        if (product.getQuantity() <= 0) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Sản phẩm đã hết hàng");
        }

        Optional<CartItem> existing = cartItemRepo.findByUserIdAndProductId(user.getId(), product.getId());
        CartItem item;
        if (existing.isPresent()) {
            item = existing.get();
            int newQty = item.getQuantity() + quantity;
            if (newQty > product.getQuantity()) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                        "Số lượng trong kho không đủ (còn " + product.getQuantity() + " sản phẩm)");
            }
            item.setQuantity(newQty);
        } else {
            if (quantity > product.getQuantity()) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                        "Số lượng trong kho không đủ (còn " + product.getQuantity() + " sản phẩm)");
            }
            item = new CartItem(user, product, quantity);
        }
        return cartItemRepo.save(item);
    }

    @Override
    @Transactional
    public CartItem updateQuantity(User user, Integer productId, int quantity) {
        Optional<CartItem> existing = cartItemRepo.findByUserIdAndProductId(user.getId(), productId);
        if (!existing.isPresent()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Không tìm thấy sản phẩm trong giỏ hàng");
        }
        CartItem item = existing.get();
        if (quantity <= 0) {
            cartItemRepo.delete(item);
            return null;
        }
        if (quantity > item.getProduct().getQuantity()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Số lượng trong kho không đủ (còn " + item.getProduct().getQuantity() + " sản phẩm)");
        }
        item.setQuantity(quantity);
        return cartItemRepo.save(item);
    }

    @Override
    @Transactional
    public void removeFromCart(User user, Integer productId, String productName) {
        if (productId != null) {
            cartItemRepo.deleteByUserIdAndProductId(user.getId(), productId);
            return;
        }
        if (productName != null && !productName.trim().isEmpty()) {
            Product product = productRepo.findFirstByNameOrderByIdAsc(productName.trim());
            if (product != null) {
                cartItemRepo.deleteByUserIdAndProductId(user.getId(), product.getId());
            }
        }
    }

    @Override
    @Transactional
    public void clearCart(Integer userId) {
        cartItemRepo.deleteByUserId(userId);
    }
}

