package com.eCommerce.dao;

import com.eCommerce.entity.Category;
import com.eCommerce.entity.Product;
import com.eCommerce.entity.User;

import java.util.List;

public interface ICommonDao {

    void saveUser(User user);
    User getUserByEmail(String email,String  password);
    void  saveCategory(Category category);
    List<Category> getAllCategory();
    Category getCategoryById(Integer id);
    void saveProduct(Product product);
    List<Product> getAllProducts();
    List<User> getAllUsers();
    List<Product> getAllProductByCategory(Integer categoryId);
}
