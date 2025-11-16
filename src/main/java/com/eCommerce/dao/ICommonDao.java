package com.eCommerce.dao;

import com.eCommerce.entity.User;

public interface ICommonDao {

    void saveUser(User user);

    User getUserByEmail(String email,String  password);
}
