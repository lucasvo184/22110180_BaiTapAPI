package com.example.baitapapi.graphql;

import com.example.baitapapi.model.Category;
import com.example.baitapapi.model.Product;
import com.example.baitapapi.service.CategoryService;
import com.example.baitapapi.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.graphql.data.method.annotation.Argument;
import org.springframework.graphql.data.method.annotation.QueryMapping;
import org.springframework.graphql.data.method.annotation.SchemaMapping;
import org.springframework.stereotype.Controller;

import java.util.List;

@Controller
public class ProductResolver {
    
    @Autowired
    private ProductService productService;
    
    @Autowired
    private CategoryService categoryService;
    
    @QueryMapping
    public List<Product> products() {
        return productService.getAllProducts();
    }
    
    @QueryMapping
    public Product product(@Argument Long id) {
        return productService.getProductById(id);
    }
    
    @QueryMapping
    public List<Product> productsByCategory(@Argument Long categoryId) {
        return productService.getProductsByCategory(categoryId);
    }
    
    @QueryMapping
    public List<Product> topSellingProducts() {
        return productService.getTopSellingProducts();
    }
    
    @QueryMapping
    public List<Product> recentProducts() {
        return productService.getRecentProducts();
    }
    
    @QueryMapping
    public List<Category> categories() {
        return categoryService.getAllCategories();
    }
    
    @QueryMapping
    public Category category(@Argument Long id) {
        return categoryService.getCategoryById(id);
    }
    
    @SchemaMapping
    public Category category(Product product) {
        return product.getCategory();
    }
    
    @SchemaMapping
    public List<Product> products(Category category) {
        return productService.getProductsByCategory(category.getId());
    }
}

