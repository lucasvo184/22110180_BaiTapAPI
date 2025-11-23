package com.example.baitapapi.repository;

import com.example.baitapapi.model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    List<Product> findByCategoryId(Long categoryId);
    
    @Query(value = "SELECT * FROM products ORDER BY sold_quantity DESC LIMIT 10", nativeQuery = true)
    List<Product> findTop10BySoldQuantity();
    
    @Query("SELECT p FROM Product p WHERE p.createdAt >= :date ORDER BY p.createdAt DESC")
    List<Product> findProductsCreatedInLast7Days(@Param("date") LocalDateTime date);
}

