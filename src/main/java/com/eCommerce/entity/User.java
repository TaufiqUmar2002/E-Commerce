package com.eCommerce.entity;

import jakarta.persistence.*;
import org.jooq.impl.QOM;

@Entity
@Table(name = "user_ecommerce")
public class User {

    @Id
    @SequenceGenerator(name = "user_eSeq",sequenceName = "user_eSeq")
    @GeneratedValue(strategy = GenerationType.SEQUENCE,generator = "user_eSeq")
    @Column(name = "id")
    private Integer userId;

    @Column(name = "user_name")
    private String userName;

    @Column(name = "user_email")
    private String userEmail;

    private String password;

    @Column(name = "user_phone")
    private String userPhone;

    @Column(name = "user_pic_location")
    private String userPicLocation;

    @Column(name = "user_address",length = 1500)
    private String userAddress;
    @Column(name = "user_type")
    private String userType;

    public User(String userName, String userEmail, String password, String userPhone, String userPicLocation, String userAddress,String userType) {
        this.userName = userName;
        this.userEmail = userEmail;
        this.password = password;
        this.userPhone = userPhone;
        this.userPicLocation = userPicLocation;
        this.userAddress = userAddress;
        this.userType = userType;
    }
    public User(){

    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getUserEmail() {
        return userEmail;
    }

    public void setUserEmail(String userEmail) {
        this.userEmail = userEmail;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getUserPhone() {
        return userPhone;
    }

    public void setUserPhone(String userPhone) {
        this.userPhone = userPhone;
    }

    public String getUserPicLocation() {
        return userPicLocation;
    }

    public void setUserPicLocation(String userPicLocation) {
        this.userPicLocation = userPicLocation;
    }

    public String getUserAddress() {
        return userAddress;
    }

    public void setUserAddress(String userAddress) {
        this.userAddress = userAddress;
    }

    public String getUserType() {
        return userType;
    }

    public void setUserType(String userType) {
        this.userType = userType;
    }
}
