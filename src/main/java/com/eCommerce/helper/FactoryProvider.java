package com.eCommerce.helper;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

public class FactoryProvider {
    public static  SessionFactory factory; ;

   public static SessionFactory getFactory() {

        if (factory == null) {
            try{
                factory = new Configuration().configure("hibernate.cfg.xml").buildSessionFactory();
            }
            catch (Exception e) {
                System.out.println("Error creating factory: " + e.getMessage());
                e.printStackTrace();
            }
        }
        return factory;
    }

    public static void closeFactory() {
        if (factory != null) {
            factory.close();
        }
    }

}
