package com.eCommerce.dao;

import com.eCommerce.entity.Category;
import com.eCommerce.entity.Product;
import com.eCommerce.entity.User;
import com.eCommerce.helper.FactoryProvider;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.SelectionQuery;

import java.util.List;

public class CommonDao implements ICommonDao{
    @Override
    public void saveUser(User user) {
       Session session = FactoryProvider.getFactory().openSession();
       Transaction txn = session.beginTransaction();
       session.persist(user);
       txn.commit();
       session.close();
    }

    @Override
    public User getUserByEmail(String email,String password) {
        try{
            Session session = FactoryProvider.getFactory().openSession();
            SelectionQuery<User> query =session.createSelectionQuery("from User u where u.userEmail =:email and password =:password",User.class);
            query.setParameter("email",email);
            query.setParameter("password",password);
            return query.getSingleResult();
        }
        catch (Exception e){
            e.getStackTrace();
        }
        return null;
    }

    @Override
    public void saveCategory(Category category) {
       Session session = FactoryProvider.getFactory().openSession();
       Transaction txn =session.beginTransaction();
       session.persist(category);
       txn.commit();
       session.close();
    }

    @Override
    public List<Category> getAllCategory() {
        Session session = FactoryProvider.getFactory().openSession();
        SelectionQuery<Category> query = session.createSelectionQuery("from Category",Category.class);
        return query.getResultList();
    }

    @Override
    public Category getCategoryById(Integer id) {
        Session session = FactoryProvider.getFactory().openSession();
        return session.find(Category.class,id);
    }

    @Override
    public void saveProduct(Product product) {
        Session session = FactoryProvider.getFactory().openSession();
        Transaction txn = session.beginTransaction();
        session.persist(product);
        txn.commit();
        session.close();
    }

    @Override
    public List<Product> getAllProducts() {
        Session session =FactoryProvider.getFactory().openSession();
        SelectionQuery<Product> query =session.createSelectionQuery("from Product",Product.class);
        return query.getResultList();
    }

    @Override
    public List<User> getAllUsers() {
        Session session = FactoryProvider.getFactory().openSession();
        SelectionQuery<User> query = session.createSelectionQuery("from User",User.class);
        return query.getResultList();
    }

    @Override
    public List<Product> getAllProductByCategory(Integer categoryId) {
        Session session = FactoryProvider.getFactory().openSession();
        SelectionQuery<Product> query = session.createSelectionQuery("from Product p where p.category.categoryId=:categoryID",Product.class);
        query.setParameter("categoryID",categoryId);
        return query.getResultList();
    }

}
