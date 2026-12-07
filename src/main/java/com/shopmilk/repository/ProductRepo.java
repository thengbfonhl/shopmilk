package com.shopmilk.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.shopmilk.entities.Product;

@Repository
public interface ProductRepo extends JpaRepository<Product, Integer> {

    // Tìm theo tên chứa chuỗi
    List<Product> findByNameContaining(String q);

    // Tìm theo khoảng giá
    List<Product> findByPriceBetween(long from, long to);

    // Tìm theo category
    List<Product> findByCategoryId(int categoryId);

    // Tìm theo category và khoảng giá
    List<Product> findByCategoryIdAndPriceBetween(int categoryId, long from, long to);

    // Tìm sản phẩm theo tên chính xác (có thể trùng tên, nên lấy bản ghi đầu tiên theo id)
    Product findFirstByNameOrderByIdAsc(String name);

    // Top N sản phẩm bán chạy nhất (tổng quantity từ ORDER_DETAILS, đơn đã hoàn thành)
    @Query(nativeQuery = true, value =
        "SELECT p.ID, p.NAME, p.IMAGE, SUM(od.QUANTITY) as total_sold " +
        "FROM PRODUCTS p " +
        "JOIN ORDER_DETAILS od ON p.ID = od.PRODUCT_ID " +
        "JOIN ORDERS o ON o.ID = od.ORDER_ID " +
        "WHERE o.STATUS = 2 " +
        "GROUP BY p.ID, p.NAME, p.IMAGE " +
        "ORDER BY total_sold DESC " +
        "FETCH FIRST ?1 ROWS ONLY")
    List<Object> getTopBestSellers(int limit);

    // Sản phẩm bán nhiều nhất theo số lượng trong các đơn đã hoàn thành.
    @Query(nativeQuery = true, value =
        "SELECT p.* " +
        "FROM PRODUCTS p " +
        "JOIN ( " +
        "  SELECT od.PRODUCT_ID, SUM(od.QUANTITY) AS TOTAL_SOLD " +
        "  FROM ORDER_DETAILS od " +
        "  JOIN ORDERS o ON o.ID = od.ORDER_ID " +
        "  WHERE o.STATUS = 2 " +
        "  GROUP BY od.PRODUCT_ID " +
        ") sold ON sold.PRODUCT_ID = p.ID " +
        "ORDER BY sold.TOTAL_SOLD DESC, p.ID ASC " +
        "FETCH FIRST ?1 ROWS ONLY")
    List<Product> findTopSellingProducts(int limit);

    // Tổng số lượng đã bán theo từng sản phẩm (cho thống kê)
    @Query(nativeQuery = true, value =
        "SELECT p.ID, p.NAME, p.QUANTITY as stock, COALESCE(SUM(od.QUANTITY), 0) as sold " +
        "FROM PRODUCTS p " +
        "LEFT JOIN ORDER_DETAILS od ON p.ID = od.PRODUCT_ID " +
        "LEFT JOIN ORDERS o ON o.ID = od.ORDER_ID AND o.STATUS = 2 " +
        "GROUP BY p.ID, p.NAME, p.QUANTITY " +
        "ORDER BY sold DESC " +
        "FETCH FIRST ?1 ROWS ONLY")
    List<Object[]> getProductStockAndSold(int limit);
}
