package com.shopmilk.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import com.shopmilk.entities.Order;

public interface OrderRepo extends JpaRepository<Order, Integer> {
    List<Order> findByStatusOrderByIdDesc(int status);

    List<Order> findAllByOrderByIdDesc();

    @Query("SELECT DISTINCT o FROM Order o LEFT JOIN FETCH o.orderDetails d LEFT JOIN FETCH d.product WHERE o.userId = :userId ORDER BY o.date DESC, o.id DESC")
    List<Order> findCustomerOrdersWithDetails(@Param("userId") Integer userId);

    @Query(value = "SELECT EXTRACT(MONTH FROM \"DATE\") AS MONTH_NUM, SUM(TOTAL) AS MONTH_REVENUE FROM ORDERS WHERE STATUS = 2 GROUP BY EXTRACT(MONTH FROM \"DATE\") ORDER BY MONTH_NUM", nativeQuery = true)
    List<Object[]> getMonthlyRevenue();

    // Doanh thu theo thứ trong tuần (1=Chủ nhật, 2=Thứ 2, ..., 7=Thứ 7)
    @Query(value = "SELECT TO_NUMBER(TO_CHAR(\"DATE\", 'D')) AS day_of_week, SUM(TOTAL) FROM ORDERS WHERE STATUS = 2 GROUP BY TO_CHAR(\"DATE\", 'D') ORDER BY day_of_week", nativeQuery = true)
    List<Object[]> getWeeklyRevenue();

    @Query("SELECT COUNT(o) FROM Order o WHERE o.status = :status")
    long countByStatus(int status);
}
