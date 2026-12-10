package com.shopmilk.service;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Locale;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

@Service
public class ProductImageStorageService {

    private final Path uploadRoot;

    public ProductImageStorageService(@Value("${shopmilk.upload-dir:./storage/app/public}") String uploadDir) {
        this.uploadRoot = Paths.get(uploadDir).toAbsolutePath().normalize();
    }

    /** Stores an image under storage/app/public/products and returns its public storage path. */
    public String store(MultipartFile image) throws IOException {
        if (image == null || image.isEmpty()) {
            return null;
        }

        String contentType = image.getContentType();
        if (contentType == null || !contentType.toLowerCase(Locale.ROOT).startsWith("image/")) {
            throw new IllegalArgumentException("Tệp tải lên phải là ảnh.");
        }

        String originalName = image.getOriginalFilename();
        String extension = "";
        if (originalName != null) {
            int dot = originalName.lastIndexOf('.');
            if (dot >= 0) {
                extension = originalName.substring(dot).toLowerCase(Locale.ROOT);
            }
        }
        if (!extension.matches("\\.(jpg|jpeg|png|gif|webp|bmp)")) {
            throw new IllegalArgumentException("Định dạng ảnh hỗ trợ: JPG, PNG, GIF, WEBP, BMP.");
        }

        Path productsDir = uploadRoot.resolve("products").normalize();
        if (!productsDir.startsWith(uploadRoot)) {
            throw new IOException("Thư mục lưu ảnh không hợp lệ.");
        }
        Files.createDirectories(productsDir);

        String fileName = UUID.randomUUID().toString().replace("-", "") + extension;
        try (InputStream input = image.getInputStream()) {
            Files.copy(input, productsDir.resolve(fileName));
        }
        return "storage/products/" + fileName;
    }

    public String getUploadRootUri() {
        String uri = uploadRoot.toUri().toString();
        return uri.endsWith("/") ? uri : uri + "/";
    }
}
