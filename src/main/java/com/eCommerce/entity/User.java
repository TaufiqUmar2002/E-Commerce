package com.eCommerce.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import org.jooq.impl.QOM;

@Entity
@Table(name = "user_ecommerce")
public class User {

    private Integer userId;

    private String userName;

    private String userEmail;

    private String password;

    private String userPhone;

    private String userPicLocation;

    private String userAddress;

}
