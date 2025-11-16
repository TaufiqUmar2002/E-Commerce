package com.eCommerce.dao;

import com.eCommerce.entity.User;
import com.eCommerce.helper.FactoryProvider;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.SelectionQuery;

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

}
