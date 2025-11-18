package com.eCommerce.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "product_ecommerce")
public class Product {

    @Id
    @SequenceGenerator(name = "product_e",sequenceName = "product_e")
    @GeneratedValue(strategy = GenerationType.SEQUENCE,generator = "product_e")
    private Integer pId;

    private String pName;

    private String pDesc;

    private String pPhoto;

    private int pPrice;

    private int pDiscount;

    private int pQuantity;

    public Product(String pName, String pDesc, String pPhoto, int pPrice, int pDiscount, int pQuantity, Category category) {
        this.pName = pName;
        this.pDesc = pDesc;
        this.pPhoto = pPhoto;
        this.pPrice = pPrice;
        this.pDiscount = pDiscount;
        this.pQuantity = pQuantity;
        this.category = category;
    }
    public Product(){}

    @ManyToOne
    @JoinColumn(name = "category_id")
    private Category category;

    public Integer getpId() {
        return pId;
    }

    public void setpId(Integer pId) {
        this.pId = pId;
    }

    public String getpName() {
        return pName;
    }

    public void setpName(String pName) {
        this.pName = pName;
    }

    public String getpDesc() {
        return pDesc;
    }

    public void setpDesc(String pDesc) {
        this.pDesc = pDesc;
    }

    public String getpPhoto() {
        return pPhoto;
    }

    public void setpPhoto(String pPhoto) {
        this.pPhoto = pPhoto;
    }

    public int getpPrice() {
        return pPrice;
    }

    public void setpPrice(int pPrice) {
        this.pPrice = pPrice;
    }

    public int getpDiscount() {
        return pDiscount;
    }

    public void setpDiscount(int pDiscount) {
        this.pDiscount = pDiscount;
    }

    public int getpQuantity() {
        return pQuantity;
    }

    public void setpQuantity(int pQuantity) {
        this.pQuantity = pQuantity;
    }

    public Category getCategory() {
        return category;
    }

    public void setCategory(Category category) {
        this.category = category;
    }

    public Integer getPriceAfterApplyingDiscount(){
        int discount = (int)((this.getpDiscount()*this.getpPrice())/100.0);
        return  this.getpPrice()-discount;
    }
}
